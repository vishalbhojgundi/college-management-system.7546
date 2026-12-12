
<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>BTVP HIGH SCHOOL | Student Management</title>

    <meta name="description"
          content="BTVP High School student information and academic management portal.">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">

    <style>
    .hero {
        background:
            linear-gradient(
                rgba(10, 35, 70, 0.65),
                rgba(10, 35, 70, 0.65)
            ),
            url("${pageContext.request.contextPath}/images/school-background.jpg");

        background-size: cover;
        background-position: center;
        background-repeat: no-repeat;
    }
        /* ===============================
           SCHOOL PHOTO GALLERY
        =============================== */

        .gallery-section {
            background: #f7f9fc;
        }

        .gallery-note {
            text-align: center;
            color: #687386;
            font-size: 13px;
            margin: -15px 0 25px;
        }

        .gallery-filters {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 10px;
            margin-bottom: 30px;
        }

        .gallery-filter {
            border: 1px solid #d7deea;
            background: white;
            color: #26364d;
            padding: 10px 20px;
            border-radius: 25px;
            cursor: pointer;
            font-weight: 600;
            transition: .2s;
        }

        .gallery-filter:hover,
        .gallery-filter.active {
            background: #174ea6;
            color: white;
            border-color: #174ea6;
        }

        .gallery-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 22px;
        }

        .gallery-item {
            position: relative;
            overflow: hidden;
            border-radius: 14px;
            background: white;
            box-shadow: 0 5px 20px rgba(0,0,0,.09);
            cursor: pointer;
        }

        .gallery-item img {
            display: block;
            width: 100%;
            height: 250px;
            object-fit: cover;
            transition: transform .4s;
        }

        .gallery-item:hover img {
            transform: scale(1.06);
        }

        .gallery-caption {
            padding: 14px 16px;
            font-weight: 600;
            color: #24344b;
        }

        .gallery-item.hidden {
            display: none;
        }

        /* Image preview */

        .gallery-modal {
            display: none;
            position: fixed;
            z-index: 9999;
            inset: 0;
            background: rgba(0,0,0,.92);
            align-items: center;
            justify-content: center;
            padding: 30px;
        }

        .gallery-modal.show {
            display: flex;
        }

        .gallery-modal img {
            max-width: 90%;
            max-height: 85vh;
            object-fit: contain;
            border-radius: 8px;
        }

        .gallery-close {
            position: absolute;
            top: 18px;
            right: 30px;
            border: none;
            background: transparent;
            color: white;
            font-size: 42px;
            cursor: pointer;
        }

        @media (max-width: 768px) {
            .gallery-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 480px) {
            .gallery-grid {
                grid-template-columns: 1fr;
            }

            .gallery-item img {
                height: 220px;
            }

            .gallery-modal img {
                max-width: 100%;
            }
        }
    </style>
</head>

<body>

<header class="site-header">
    <div class="container header-inner">

        <a class="brand" href="${pageContext.request.contextPath}/">
            <span class="brand-logo">B</span>

            <span class="brand-text">
                <span class="brand-name">BTVP HIGH SCHOOL</span>
                <span class="brand-subtitle">
                    Education · Excellence · Success
                </span>
            </span>
        </a>

        <nav class="main-nav" aria-label="Main navigation">
            <a href="#home">Home</a>
            <a href="#about">About College</a>
            <a href="#gallery">Gallery</a>
            <a href="#staff">Staff</a>
            <a href="#achievements">Achievements</a>
            <a href="#contact">Contact</a>

            <a class="nav-login"
               href="${pageContext.request.contextPath}/login.jsp">
                Admin / Staff Login
            </a>
        </nav>

    </div>
</header>

<main>

    <!-- ===============================
         HERO SECTION
    =============================== -->

    <section class="hero" id="home">
        <div class="container hero-inner">

            <div class="hero-content">
                <span class="hero-label">Welcome to our institution</span>

                <h1>Building Knowledge.<br>Shaping the Future.</h1>

                <p>
                    Welcome to BTVP HIGH SCHOOL. We are committed to
                    quality education, student development, and creating
                    a supportive environment where every student can grow
                    and succeed.
                </p>

                <div class="hero-actions">
                    <a class="btn btn-white" href="#student-search">
                        Search Student Results
                    </a>

                    <a class="btn btn-outline" href="#about">
                        Discover Our School
                    </a>
                </div>
            </div>

            <aside class="hero-panel">
                <h2>Student Information Portal</h2>

                <p>
                    Access student information using the registration
                    number provided by the school.
                </p>

                <div class="hero-panel-list">
                    <div class="hero-panel-item">
                        <span class="hero-panel-icon">&#10003;</span>
                        Student information lookup
                    </div>

                    <div class="hero-panel-item">
                        <span class="hero-panel-icon">&#128218;</span>
                        Academic information
                    </div>

                    <div class="hero-panel-item">
                        <span class="hero-panel-icon">&#128274;</span>
                        Staff and administrator access
                    </div>
                </div>
            </aside>

        </div>
    </section>


    <!-- ===============================
         STUDENT SEARCH
    =============================== -->

    <section class="search-section" id="student-search">
        <div class="container">

            <div class="search-card">
                <h2>Find Student Information</h2>

                <p>
                    Enter the student's registration number to view
                    the available student and academic details.
                </p>

                <form class="search-form"
                      action="${pageContext.request.contextPath}/searchStudent"
                      method="get">

                    <input
                        type="text"
                        id="regNo"
                        name="regNo"
                        placeholder="Example: BTVP2026STD01"
                        aria-label="Student registration number"
                        autocomplete="off"
                        required>

                    <button type="submit" class="btn btn-primary">
                        Search Student
                    </button>

                </form>
            </div>

        </div>
    </section>


    <!-- ===============================
         ABOUT SCHOOL
    =============================== -->

    <section class="section" id="about">
        <div class="container">

            <h2 class="section-heading">About Our School</h2>

            <p class="section-description">
                Our aim is to support students through quality teaching,
                academic guidance, discipline, and opportunities to
                develop their knowledge and abilities.
            </p>

            <div class="card-grid">

                <article class="card">
                    <div class="card-icon">&#128218;</div>
                    <h3>Quality Education</h3>
                    <p>
                        Encourage learning, understanding, curiosity,
                        and strong academic foundations.
                    </p>
                </article>

                <article class="card">
                    <div class="card-icon">&#127919;</div>
                    <h3>Student Development</h3>
                    <p>
                        Support students in developing confidence,
                        responsibility, and practical skills.
                    </p>
                </article>

                <article class="card">
                    <div class="card-icon">&#129309;</div>
                    <h3>Supportive Environment</h3>
                    <p>
                        Promote respect, cooperation, discipline,
                        and positive relationships.
                    </p>
                </article>

            </div>
        </div>
    </section>


    <!-- ===============================
         SCHOOL PHOTO GALLERY
    =============================== -->

    <section class="section gallery-section" id="gallery">
        <div class="container">

            <h2 class="section-heading">Our School Gallery</h2>

            <p class="section-description">
                Explore learning environments, classrooms,
                technology, and school life.
            </p>

            <p class="gallery-note">
                These are illustrative stock photographs.
                They are not verified photographs of BTVP HIGH SCHOOL.
            </p>

            <!-- Gallery category filters -->

            <div class="gallery-filters">

                <button type="button"
                        class="gallery-filter active"
                        data-filter="all">
                    All Photos
                </button>

                <button type="button"
                        class="gallery-filter"
                        data-filter="campus">
                    Campus
                </button>

                <button type="button"
                        class="gallery-filter"
                        data-filter="classroom">
                    Classrooms
                </button>

                <button type="button"
                        class="gallery-filter"
                        data-filter="activities">
                    Activities
                </button>

                <button type="button"
                        class="gallery-filter"
                        data-filter="teachers">
                    Teachers
                </button>

            </div>


            <!-- Gallery photos -->

            <div class="gallery-grid">

                <!-- Campus -->

                <article class="gallery-item" data-category="campus">
                    <img
                        src="https://images.unsplash.com/photo-1562774053-701939374585?auto=format&fit=crop&w=1200&q=80"
                        alt="Illustrative school building"
                        loading="lazy">

                    <div class="gallery-caption">
                        School Campus
                    </div>
                </article>


                <!-- Classroom -->

                <article class="gallery-item" data-category="classroom">
                    <img
                        src="https://images.unsplash.com/photo-1580582932707-520aed937b7b?auto=format&fit=crop&w=1200&q=80"
                        alt="Illustrative classroom"
                        loading="lazy">

                    <div class="gallery-caption">
                        Classroom Learning
                    </div>
                </article>


                <!-- Computer lab -->

                <article class="gallery-item" data-category="classroom">
                    <img
                        src="https://images.pexels.com/photos/10643463/pexels-photo-10643463.jpeg?auto=compress&dpr=1&w=1200"
                        alt="Students learning in a computer lab"
                        loading="lazy">

                    <div class="gallery-caption">
                        Computer Laboratory
                    </div>
                </article>


                <!-- Student activities -->

                <article class="gallery-item" data-category="activities">
                    <img
                        src="https://images.pexels.com/photos/5212337/pexels-photo-5212337.jpeg?auto=compress&dpr=1&w=1200"
                        alt="Teacher interacting with students"
                        loading="lazy">

                    <div class="gallery-caption">
                        Student Participation
                    </div>
                </article>


                <!-- Teachers -->

                <article class="gallery-item" data-category="teachers">
                    <img
                        src="https://images.unsplash.com/photo-1509062522246-3755977927d7?auto=format&fit=crop&w=1200&q=80"
                        alt="Illustrative teaching environment"
                        loading="lazy">

                    <div class="gallery-caption">
                        Teaching Environment
                    </div>
                </article>


                <!-- Activities -->

                <article class="gallery-item" data-category="activities">
                    <img
                        src="https://images.unsplash.com/photo-1503676260728-1c00da094a0b?auto=format&fit=crop&w=1200&q=80"
                        alt="Students studying together"
                        loading="lazy">

                    <div class="gallery-caption">
                        Learning Together
                    </div>
                </article>

            </div>

        </div>
    </section>


    <!-- ===============================
         STAFF
    =============================== -->

    <section class="section" id="staff"
             style="background: #edf2f9;">

        <div class="container">

            <h2 class="section-heading">Our Staff</h2>

            <p class="section-description">
                Teachers and staff contribute to student learning,
                academic guidance, and the smooth functioning of
                the school.
            </p>

            <div class="card-grid">

                <article class="card">
                    <div class="card-icon">&#128104;&#8205;&#127979;</div>
                    <h3>Dedicated Teachers</h3>
                    <p>
                        Helping students understand subjects and
                        strengthen their academic foundations.
                    </p>
                </article>

                <article class="card">
                    <div class="card-icon">&#128100;</div>
                    <h3>Academic Guidance</h3>
                    <p>
                        Supporting students in their learning
                        progress and educational development.
                    </p>
                </article>

                <article class="card">
                    <div class="card-icon">&#128188;</div>
                    <h3>School Administration</h3>
                    <p>
                        Managing student records, academic activities,
                        and essential school information.
                    </p>
                </article>

            </div>
        </div>
    </section>


    <!-- ===============================
         ACHIEVEMENTS
    =============================== -->

    <section class="section" id="achievements">
        <div class="container">

            <h2 class="section-heading">Our Commitment</h2>

            <p class="section-description">
                We focus on the essential foundations of a successful
                educational experience.
            </p>

            <div class="card-grid">

                <article class="card">
                    <div class="card-icon">&#127942;</div>
                    <h3>Academic Progress</h3>
                    <p>
                        Encourage continuous improvement in learning
                        and academic performance.
                    </p>
                </article>

                <article class="card">
                    <div class="card-icon">&#127793;</div>
                    <h3>Overall Growth</h3>
                    <p>
                        Promote personal development, confidence,
                        good habits, and responsibility.
                    </p>
                </article>

                <article class="card">
                    <div class="card-icon">&#11088;</div>
                    <h3>Future Readiness</h3>
                    <p>
                        Inspire students to set goals and prepare
                        for future educational opportunities.
                    </p>
                </article>

            </div>
        </div>
    </section>


    <!-- ===============================
         CONTACT
    =============================== -->

    <section class="section" id="contact"
             style="background: #edf2f9;">

        <div class="container">

            <h2 class="section-heading">Contact &amp; Information</h2>

            <p class="section-description">
                For student records, academic information, or
                administrative assistance, please contact the school
                office.
            </p>

            <div class="content-panel">

                <h3>BTVP HIGH SCHOOL</h3>

                <p class="muted">
                    Please contact the school office for verified
                    address details, office hours, and other official
                    contact information.
                </p>

                <a class="btn btn-primary"
                   href="${pageContext.request.contextPath}/login.jsp">
                    Staff / Admin Login
                </a>

            </div>
        </div>
    </section>

</main>


<!-- ===============================
     IMAGE PREVIEW MODAL
=============================== -->

<div class="gallery-modal" id="galleryModal">

    <button type="button"
            class="gallery-close"
            id="galleryClose"
            aria-label="Close image preview">
        &times;
    </button>

    <img id="galleryModalImage"
         src=""
         alt="Enlarged gallery photograph">

</div>


<!-- ===============================
     FOOTER
=============================== -->

<footer class="site-footer">
    <div class="container footer-inner">

        <p>
            &copy; <%= java.time.Year.now().getValue() %>
            BTVP HIGH SCHOOL. All rights reserved.
        </p>

        <div class="footer-links">
            <a href="#home">Home</a>
            <a href="#about">About</a>
            <a href="#student-search">Student Search</a>
            <a href="#gallery">Gallery</a>
            <a href="#contact">Contact</a>
        </div>

    </div>
</footer>


<!-- ===============================
     GALLERY JAVASCRIPT
=============================== -->

<script>
document.addEventListener("DOMContentLoaded", function () {

    // Gallery filter

    const filters = document.querySelectorAll(".gallery-filter");
    const items = document.querySelectorAll(".gallery-item");

    filters.forEach(function (button) {

        button.addEventListener("click", function () {

            filters.forEach(function (filter) {
                filter.classList.remove("active");
            });

            button.classList.add("active");

            const selectedCategory = button.dataset.filter;

            items.forEach(function (item) {

                const category = item.dataset.category;

                const matches =
                    selectedCategory === "all" ||
                    selectedCategory === category;

                item.classList.toggle("hidden", !matches);

            });

        });

    });


    // Image preview

    const modal = document.getElementById("galleryModal");
    const modalImage = document.getElementById("galleryModalImage");
    const closeButton = document.getElementById("galleryClose");

    items.forEach(function (item) {

        const image = item.querySelector("img");

        image.addEventListener("click", function () {

            modalImage.src = this.src;
            modalImage.alt = this.alt;

            modal.classList.add("show");

        });

    });


    // Close preview button

    closeButton.addEventListener("click", function () {

        modal.classList.remove("show");
        modalImage.src = "";

    });


    // Close by clicking outside image

    modal.addEventListener("click", function (event) {

        if (event.target === modal) {

            modal.classList.remove("show");
            modalImage.src = "";

        }

    });


    // Close using Escape key

    document.addEventListener("keydown", function (event) {

        if (event.key === "Escape") {

            modal.classList.remove("show");
            modalImage.src = "";

        }

    });

});
</script>

</body>
</html>
