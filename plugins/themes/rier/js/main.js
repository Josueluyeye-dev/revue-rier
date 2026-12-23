(function () {
	var panel = document.getElementById('rier-navigation');
	var header = document.querySelector('.rier-header');
	if (panel && header && window.MutationObserver) {
		new MutationObserver(function () {
			header.classList.toggle('rier-menu-open', panel.classList.contains('pkp_site_nav_menu--isOpen'));
		}).observe(panel, { attributes: true, attributeFilter: ['class'] });
	}

	document.addEventListener('click', function (event) {
		var toggle = event.target.closest('.rier-nav-toggle');
		if (toggle && panel) {
			window.setTimeout(function () {
				var open = panel.classList.contains('pkp_site_nav_menu--isOpen');
				toggle.setAttribute('aria-expanded', open ? 'true' : 'false');
			}, 0);
			return;
		}

		var button = event.target.closest('.rier-copy');
		if (!button) {
			return;
		}
		var value = button.getAttribute('data-rier-copy');
		if (!value || !navigator.clipboard) {
			return;
		}
		navigator.clipboard.writeText(value).then(function () {
			var previous = button.textContent;
			button.textContent = 'Lien copié';
			window.setTimeout(function () {
				button.textContent = previous;
			}, 2000);
		});
	});

	var hero = document.querySelector('.rier-hero');
	if (!hero) {
		return;
	}
	var slides = hero.querySelectorAll('.rier-hero-slide');
	var dots = hero.querySelectorAll('.rier-hero-dot');
	var index = 0;
	var timer = null;

	function show(next) {
		index = (next + slides.length) % slides.length;
		slides.forEach(function (slide, i) {
			slide.classList.toggle('is-active', i === index);
		});
		dots.forEach(function (dot, i) {
			if (i === index) {
				dot.setAttribute('aria-current', 'true');
			} else {
				dot.removeAttribute('aria-current');
			}
		});
	}

	function stop() {
		window.clearInterval(timer);
		timer = null;
	}

	function start() {
		stop();
		if (window.matchMedia('(prefers-reduced-motion: reduce)').matches) {
			return;
		}
		timer = window.setInterval(function () {
			show(index + 1);
		}, 7000);
	}

	hero.querySelector('.rier-hero-next').addEventListener('click', function () {
		show(index + 1);
		start();
	});
	hero.querySelector('.rier-hero-prev').addEventListener('click', function () {
		show(index - 1);
		start();
	});
	dots.forEach(function (dot, i) {
		dot.addEventListener('click', function () {
			show(i);
			start();
		});
	});
	hero.addEventListener('mouseenter', stop);
	hero.addEventListener('mouseleave', start);
	hero.addEventListener('focusin', stop);
	hero.addEventListener('focusout', function (event) {
		if (!hero.contains(event.relatedTarget)) {
			start();
		}
	});
	start();
})();

(function () {
	var root = document.querySelector('[data-rier-festive]');
	if (!root) {
		return;
	}
	var bubbles = Array.prototype.slice.call(root.querySelectorAll('.rier-bubble'));
	var tree = root.querySelector('[data-rier-tree]');
	var status = document.getElementById('rier-festive-status');
	var reset = root.querySelector('[data-rier-festive-reset]');
	var total = bubbles.length;
	var popped = 0;

	function setStatus() {
		if (!status) {
			return;
		}
		if (popped >= total) {
			status.textContent = 'Sapin allumé — joyeuses fêtes · RIER';
		} else {
			status.textContent = 'Bulles ' + popped + '/' + total + ' — allumez le sapin';
		}
	}

	function lightTree() {
		if (!tree) {
			return;
		}
		var lights = tree.querySelectorAll('.rier-tree-light');
		lights.forEach(function (light, i) {
			light.classList.toggle('is-on', i < popped);
		});
		if (popped >= total) {
			tree.classList.add('is-lit');
			root.classList.add('is-complete');
			if (reset) {
				reset.hidden = false;
			}
		}
	}

	function popBubble(bubble) {
		if (!bubble || bubble.classList.contains('is-popped')) {
			return;
		}
		bubble.classList.add('is-popped');
		bubble.setAttribute('aria-hidden', 'true');
		bubble.tabIndex = -1;
		popped += 1;
		setStatus();
		lightTree();
	}

	function popNext() {
		var next = bubbles.find(function (bubble) {
			return !bubble.classList.contains('is-popped');
		});
		if (next) {
			popBubble(next);
		}
	}

	bubbles.forEach(function (bubble, i) {
		bubble.setAttribute('role', 'button');
		bubble.setAttribute('aria-label', 'Éclater la bulle ' + (i + 1));
		bubble.tabIndex = 0;
		bubble.addEventListener('click', function (event) {
			event.preventDefault();
			event.stopPropagation();
			popBubble(bubble);
		});
		bubble.addEventListener('keydown', function (event) {
			if (event.key === 'Enter' || event.key === ' ') {
				event.preventDefault();
				popBubble(bubble);
			}
		});
	});

	if (status) {
		status.setAttribute('role', 'button');
		status.tabIndex = 0;
		status.title = 'Cliquer pour allumer une lumière';
		status.style.cursor = 'pointer';
		status.addEventListener('click', popNext);
		status.addEventListener('keydown', function (event) {
			if (event.key === 'Enter' || event.key === ' ') {
				event.preventDefault();
				popNext();
			}
		});
	}

	if (tree) {
		tree.style.cursor = 'pointer';
		tree.title = 'Cliquer pour allumer une lumière';
		tree.addEventListener('click', popNext);
	}

	if (reset) {
		reset.addEventListener('click', function () {
			popped = 0;
			root.classList.remove('is-complete');
			if (tree) {
				tree.classList.remove('is-lit');
				tree.querySelectorAll('.rier-tree-light').forEach(function (light) {
					light.classList.remove('is-on');
				});
			}
			bubbles.forEach(function (bubble) {
				bubble.classList.remove('is-popped');
				bubble.removeAttribute('aria-hidden');
				bubble.tabIndex = 0;
			});
			reset.hidden = true;
			setStatus();
		});
	}

	setStatus();
})();
