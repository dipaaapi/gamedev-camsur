-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.0.30 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.1.0.6537
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

-- Dumping database structure for gamedev-camsur
CREATE DATABASE IF NOT EXISTS `gamedev-camsur` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `gamedev-camsur`;

-- Dumping structure for table gamedev-camsur.activity_logs
CREATE TABLE IF NOT EXISTS `activity_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned DEFAULT NULL,
  `user_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `action` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `ip_address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `activity_logs_user_id_foreign` (`user_id`),
  CONSTRAINT `activity_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table gamedev-camsur.activity_logs: ~0 rows (approximately)

-- Dumping structure for table gamedev-camsur.admissions
CREATE TABLE IF NOT EXISTS `admissions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `enrollment_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `full_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `course` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Basic Game Development',
  `score` int NOT NULL,
  `requirements` json DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `admissions_enrollment_number_unique` (`enrollment_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table gamedev-camsur.admissions: ~0 rows (approximately)

-- Dumping structure for table gamedev-camsur.announcements
CREATE TABLE IF NOT EXISTS `announcements` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `date` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `excerpt` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `author` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Administrator',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `poll_question` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `poll_options` json DEFAULT NULL,
  `poll_votes` json DEFAULT NULL,
  `media` json DEFAULT NULL,
  `is_archived` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table gamedev-camsur.announcements: ~4 rows (approximately)
INSERT IGNORE INTO `announcements` (`id`, `date`, `title`, `excerpt`, `content`, `author`, `created_at`, `updated_at`, `poll_question`, `poll_options`, `poll_votes`, `media`, `is_archived`) VALUES
	(1, 'June 21, 2026', 'Scholarship Grant Application Deadline Extended', 'Great news! The Provincial Government of Camarines Sur has extended the enrollment and scholarship application timeline.', 'In response to numerous requests, the Provincial Government of Camarines Sur, under Governor LRay Villafuerte, has officially extended the application period for the upcoming tuition-free Game Development scholarship programs.\n\nNew Deadline: July 5, 2026.\n\nAll qualified senior high school graduates and ICT professionals resident in Camarines Sur are encouraged to complete registration online. Selected scholars receive fully-funded training, certification vouchers, and access to modern lab facilities at the CamSur IT Hub.', 'Administrator', '2026-07-10 01:21:04', '2026-07-10 01:21:04', NULL, NULL, NULL, NULL, 0),
	(2, 'June 18, 2026', 'Partnership with Global Studio for Internship Placements', 'We have officially finalized an agreement with a major Southeast Asian game outsourcing firm to provide guaranteed internships.', 'We are thrilled to announce a new partnership with regional game development giants to offer elite internship placements for our top graduates of the Advanced Game Development track. Under this cooperation, students will gain experience working directly on global AAA titles. Top performers may be offered full-time remote contracts upon graduation.', 'Administrator', '2026-07-10 01:21:04', '2026-07-10 01:21:04', NULL, NULL, NULL, NULL, 0),
	(3, 'June 10, 2026', 'New Hardware Upgrades Installed at CamSur IT Hub', 'Lab computers updated with high-end GPUs to support high-fidelity real-time rendering and Unreal Engine dev workflow.', 'To support modern development stacks including Unity, Unreal Engine 5, and Blender, our server infrastructure and workstation assets have been successfully upgraded. Over 40 terminals have been retrofitted with RTX workstations to provide lag-free real-time rendering for student projects.', 'Administrator', '2026-07-10 01:21:04', '2026-07-10 01:21:04', NULL, NULL, NULL, NULL, 0),
	(4, 'June 02, 2026', 'Unity Certification Exams Schedule Announced', 'Schedule details and preparation guides for the official Unity Certified Associate exams this mid-year.', 'Ready to certify your skillset? The official schedule for the upcoming Unity Certified User and Associate examinations is now finalized. Preparation review materials and practice simulation logins have been emailed to all currently enrolled seniors. Exams will take place at the main campus computer room on July 20-22.', 'Administrator', '2026-07-10 01:21:04', '2026-07-10 01:21:04', NULL, NULL, NULL, NULL, 0);

-- Dumping structure for table gamedev-camsur.assessment_questions
CREATE TABLE IF NOT EXISTS `assessment_questions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `question` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `option_a` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `option_b` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `option_c` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `option_d` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `correct_option` char(1) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table gamedev-camsur.assessment_questions: ~15 rows (approximately)
INSERT IGNORE INTO `assessment_questions` (`id`, `question`, `option_a`, `option_b`, `option_c`, `option_d`, `correct_option`, `created_at`, `updated_at`) VALUES
	(1, 'Which keyword in C# is used to declare a variable whose value is constant and cannot be changed after initialization?', 'A) static', 'B) const', 'C) var', 'D) mutable', 'B', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(2, 'Which built-in Unity callback method runs once per frame and is used for frame-rate dependent logic (like inputs and timers)?', 'A) Start()', 'B) Awake()', 'C) Update()', 'D) FixedUpdate()', 'C', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(3, 'What is the standard C# syntax to print debugging messages directly to the Unity Editor Console?', 'A) Console.WriteLine()', 'B) print()', 'C) Debug.Log()', 'D) System.Out.Println()', 'C', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(4, 'In C#, which generic collection should you use if you want to store a list of values but ensure that there are no duplicate entries?', 'A) List<T>', 'B) HashSet<T>', 'C) Array', 'D) Dictionary<TKey, TValue>', 'B', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(5, 'What component must be attached to a Unity GameObject for it to receive forces and be controlled by gravity?', 'A) Collider', 'B) Rigidbody', 'C) Transform', 'D) MeshRenderer', 'B', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(6, 'Which coordinates system is standard in Unity where the Y-axis points upward, X-axis points right, and Z-axis points forward?', 'A) Left-Handed Coordinate System', 'B) Right-Handed Coordinate System', 'C) Spherical Coordinate System', 'D) Polar Coordinate System', 'A', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(7, 'Which variable access modifier in C# hides the variable from other classes but allows it to be visible in the Unity Inspector?', 'A) public', 'B) [SerializeField] private', 'C) static', 'D) protected', 'B', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(8, 'In game development, what does the term "FPS" stand for when measuring engine performance?', 'A) First Person Shooter', 'B) Frames Per Second', 'C) First Phase Setup', 'D) Force Per Second', 'B', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(9, 'Which Unity compiler package is responsible for building modern UI elements using XML-like tags and CSS style sheets?', 'A) UXML', 'B) UI Toolkit', 'C) IMGUI', 'D) NGUI', 'B', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(10, 'In C#, what is the purpose of the \'using\' directive at the very top of a script file?', 'A) To declare local variables', 'B) To include external libraries or namespaces', 'C) To print logs to the console', 'D) To run conditional loops', 'B', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(11, 'Which data structure operates under the Last-In, First-Out (LIFO) rule?', 'A) Queue', 'B) Stack', 'C) List', 'D) Dictionary', 'B', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(12, 'In 3D game engines, what is the process of hiding objects that are not within the camera\'s view frustum to save CPU/GPU rendering resources?', 'A) Frustum Culling', 'B) Occlusion Culling', 'C) Raycasting', 'D) Mipmapping', 'A', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(13, 'Which operator is standard to compare two values for equality in C#?', 'A) =', 'B) ==', 'C) !=', 'D) ===', 'B', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(14, 'What does the term "Prefab" refer to in the Unity Editor?', 'A) A compiled C# script asset', 'B) A reusable template asset of a GameObject', 'C) A compressed audio format', 'D) A materials graphics shader', 'B', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(15, 'What type of variable can hold only two values: true or false?', 'A) Integer', 'B) Float', 'C) Boolean', 'D) String', 'C', '2026-07-10 01:21:04', '2026-07-10 01:21:04');

-- Dumping structure for table gamedev-camsur.cache
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table gamedev-camsur.cache: ~0 rows (approximately)

-- Dumping structure for table gamedev-camsur.cache_locks
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table gamedev-camsur.cache_locks: ~0 rows (approximately)

-- Dumping structure for table gamedev-camsur.calendar_events
CREATE TABLE IF NOT EXISTS `calendar_events` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `date` date NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `time` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `media` json DEFAULT NULL,
  `is_archived` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table gamedev-camsur.calendar_events: ~6 rows (approximately)
INSERT IGNORE INTO `calendar_events` (`id`, `date`, `type`, `time`, `title`, `description`, `created_at`, `updated_at`, `media`, `is_archived`) VALUES
	(1, '2026-06-05', 'event', '09:00 AM', 'Basic Unity Course Graduation', 'Celebrating the success of basic course graduates at the Provincial Capitol.', '2026-07-10 01:21:04', '2026-07-10 01:21:04', NULL, 0),
	(2, '2026-06-15', 'announcement', '08:00 AM', 'Enrollment Open: Advanced Course', 'Application opens for advanced game design & programming classes starting July.', '2026-07-10 01:21:04', '2026-07-10 01:21:04', NULL, 0),
	(3, '2026-06-25', 'event', '01:00 PM', 'Indie Game Showcasing & Jam', 'Students present prototype titles to local developers and advisory panel.', '2026-07-10 01:21:04', '2026-07-10 01:21:04', NULL, 0),
	(4, '2026-06-29', 'announcement', '10:00 AM', 'Academic Maintenance Shutdown', 'Main laboratory offline for server upgrades between 10 AM and 3 PM.', '2026-07-10 01:21:04', '2026-07-10 01:21:04', NULL, 0),
	(5, '2026-07-02', 'event', '09:00 AM', 'Advanced Course Orientation', 'Welcoming the incoming cohort of Advanced Game Development students.', '2026-07-10 01:21:04', '2026-07-10 01:21:04', NULL, 0),
	(6, '2026-07-10', 'event', '02:00 PM', 'Guest Lecture: Sound Design in Games', 'Industry veteran guest speaker discusses game soundtrack architecture.', '2026-07-10 01:21:04', '2026-07-10 01:21:04', NULL, 0);

-- Dumping structure for table gamedev-camsur.careers
CREATE TABLE IF NOT EXISTS `careers` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `color_class` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `border_color` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `meta_key_1` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `meta_value_1` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `meta_key_2` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `meta_value_2` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table gamedev-camsur.careers: ~50 rows (approximately)
INSERT IGNORE INTO `careers` (`id`, `title`, `category`, `description`, `color_class`, `border_color`, `meta_key_1`, `meta_value_1`, `meta_key_2`, `meta_value_2`, `created_at`, `updated_at`) VALUES
	(1, '1. Game Director', 'Leadership & Vision (Critical)', 'The ultimate creative and technical authority of a game. Guides the game\'s vision, style, mechanics, and design throughout development. Essential for aligning all departments toward a unified, cohesive experience.', 'text-amber-400', 'border-amber-500', 'Core Impact', 'Overall creative vision, final decision-making', 'Primary Aspect', 'Project Vision, Quality & Directing', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(2, '2. Creative Director', 'Design & Narrative (Critical)', 'Establishes and maintains the game\'s artistic, gameplay, and narrative vision. Inspires and directs designers, artists, and writers to deliver emotional impact and engaging design principles.', 'text-emerald-400', 'border-emerald-500', 'Core Impact', 'Creative themes, story, aesthetics, core loop', 'Primary Aspect', 'Creative Vision, Mechanics & Themes', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(3, '3. Technical Director', 'Engineering & Logic (Critical)', 'Defines the technical architecture, toolchains, and programming standards for the game engine and development tools. Crucial for establishing performance budgets, stability, and platform compilation.', 'text-indigo-400', 'border-indigo-500', 'Core Impact', 'Engine structure, code architecture, console SDKs', 'Primary Aspect', 'Technical Architecture & Optimization', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(4, '4. Executive Producer', 'Production & Operations (Critical)', 'Manages the project budget, milestone scheduling, resource allocation, and publisher/stakeholder communications. Keeps development on time and on budget to prevent scope creep.', 'text-orange-400', 'border-orange-500', 'Core Impact', 'Budgeting, milestone delivery, resource management', 'Primary Aspect', 'Milestones, Budgets & Team Velocity', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(5, '5. Art Director', 'Visual & Aesthetic (Critical)', 'Defines the visual style, color palettes, rendering styles, and stylistic guides for concept art, 3D assets, UI, and VFX. Ensures visual consistency across the entire game.', 'text-purple-400', 'border-purple-500', 'Core Impact', 'Stylistic identity, visual guidelines, lighting mood', 'Primary Aspect', 'Visual Identity, Styling & Consistency', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(6, '6. Lead Gameplay Programmer', 'Engineering & Logic (High)', 'Coordinates the programming team to code player input controls, NPC behaviors, physics integration, combat engines, and game rules. Bridges the gap between mechanics design and execution.', 'text-indigo-400', 'border-indigo-500', 'Core Impact', 'Core player movement controls, logic systems', 'Primary Aspect', 'Interactive Controls, Physics & Systems', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(7, '7. Lead Game Designer', 'Design & Systems (High)', 'Manages systems designers, level designers, and narrative designers. Refines progression pacing, game balances, economics, and overall player difficulty scaling.', 'text-emerald-400', 'border-emerald-500', 'Core Impact', 'Core loop mechanics, progression systems, balancing', 'Primary Aspect', 'Core Mechanics, Systems Design & Loops', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(8, '8. Audio Director', 'Sound & Audio (High)', 'Directs the soundscapes, dynamic musical scores, voice acting sessions, and middleware implementation (like FMOD/Wwise). Ensures auditory feedback enhances emotional immersion.', 'text-cyan-400', 'border-cyan-500', 'Core Impact', 'Music, SFX composition, voiceovers, dialogue', 'Primary Aspect', 'Immersive Soundscapes & Mixing', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(9, '9. Lead 3D Artist', 'Visual & Aesthetic (High)', 'Directs character and environment modelers to maintain asset quality. Manages rendering budgets, texture resolutions, and asset pipelines for seamless engine compatibility.', 'text-purple-400', 'border-purple-500', 'Core Impact', 'Model polygon budgets, texturing quality', 'Primary Aspect', '3D Modeling, Textures & Material Assets', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(10, '10. Systems Designer', 'Design & Systems (High)', 'Constructs underlying rules, player statistics, skill trees, item configurations, and in-game economic structures. Highly crucial for RPGs, simulation, strategy, and MMO games.', 'text-emerald-400', 'border-emerald-500', 'Core Impact', 'Player metrics, loot drop tables, stat progressions', 'Primary Aspect', 'Progression Loops & Statistics Balance', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(11, '11. Engine Programmer', 'Engineering & Logic (High)', 'Modifies or writes custom features inside Unreal Engine, Unity, or in-house game engines. Handles hardware resource allocation, multithreading logic, memory management, and file systems.', 'text-indigo-400', 'border-indigo-500', 'Core Impact', 'Core rendering architecture, input handling pipelines', 'Primary Aspect', 'Engine Framework & Memory Efficiency', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(12, '12. Graphics Programmer', 'Engineering & Visual (High)', 'Writes custom shaders and graphics pipeline code. Optimizes rendering techniques for lighting, shadows, reflection, global illumination, and post-processing visual effects.', 'text-indigo-400', 'border-indigo-500', 'Core Impact', 'Shader scripting, lighting calculations, GPU optimization', 'Primary Aspect', 'Vulkan, DirectX, HLSL & Rendering Quality', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(13, '13. Network / Multiplayer Programmer', 'Engineering & Logic (High)', 'Implements client-server networking, matchmaking systems, state replication, and lag compensation. Vital for online multiplayer games to ensure cheat prevention and low latency.', 'text-indigo-400', 'border-indigo-500', 'Core Impact', 'Online replication, TCP/UDP sockets, servers', 'Primary Aspect', 'Netcode, Matchmaking & Network Stability', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(14, '14. Level Designer', 'Design & Systems (Medium)', 'Assembles blocks, assets, and lights to build structural play spaces. Directs player flow, placements of enemies, spawn locations, quest checkpoints, and hazard traps.', 'text-emerald-400', 'border-emerald-500', 'Core Impact', 'Map layouts, level pacing, quest zones, navigation mesh', 'Primary Aspect', 'Spatial Play, Navigation & Mission Flow', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(15, '15. Narrative Director', 'Design & Narrative (Medium)', 'Oversees the writing staff, script branches, and cinematic dialogues. Coordinates with gameplay designers to integrate the main narrative theme directly into playable events.', 'text-emerald-400', 'border-emerald-500', 'Core Impact', 'Lore guides, branching choices, major script arcs', 'Primary Aspect', 'Story Arcs, Writing & Lore Continuity', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(16, '16. AI Programmer', 'Engineering & Logic (Medium)', 'Writes dynamic decision-making systems for NPCs, bosses, and environmental hazards. Utilizes behavior trees, state machines, and pathfinding to simulate challenging opponents.', 'text-indigo-400', 'border-indigo-500', 'Core Impact', 'Enemy behaviors, squad mechanics, pathfinding, stealth logic', 'Primary Aspect', 'Enemy Logic, AI Systems & Smart Combat', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(17, '17. Technical Artist', 'Art Meets Engineering (Medium)', 'Bridges the gap between developers and creative artists. Builds shader graphs, dynamic material pipelines, rigging tools, and automation scripts to optimize asset importing.', 'text-amber-400', 'border-amber-500', 'Core Impact', 'Asset pipeline tools, rigs, material shaders', 'Primary Aspect', 'Shaders, VFX Assets & Tool Pipelines', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(18, '18. 3D Character Artist', 'Visual & Aesthetic (Medium)', 'Sculpts and details high-fidelity 3D characters, creatures, and monsters. Translates 2D concept sketches into realistic or stylized game models.', 'text-purple-400', 'border-purple-500', 'Core Impact', 'Character geometry, clothing meshes, face anatomy', 'Primary Aspect', '3D Sculpting, Modeling & Character Aesthetics', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(19, '19. 3D Environment Artist', 'Visual & Aesthetic (Medium)', 'Creates world-building models such as foliage, ruins, buildings, mountains, and modular interior sets. Responsible for the visual quality of the world geometry.', 'text-purple-400', 'border-purple-500', 'Core Impact', 'Environmental props, terrain meshes, building modular sets', 'Primary Aspect', 'Environment Layouts & Prop Modeling', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(20, '20. Character Rigging Artist', 'Visual & Animation (Medium)', 'Creates bone skeletons and animation control rigs for characters and creatures. Essential for enabling animators to animate faces, joints, and garments.', 'text-purple-400', 'border-purple-500', 'Core Impact', 'Skeletal bones, skin weight painting, control handles', 'Primary Aspect', 'Bone Skeletons & Animation Control Rigs', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(21, '21. 3D Character Animator', 'Visual & Animation (Medium)', 'Creates expressive movement loops for characters including running, jumping, attacks, and idle poses. Combines hand-keyed animation and motion capture editing.', 'text-purple-400', 'border-purple-500', 'Core Impact', 'Walk cycles, keyframe transitions, facial expressions', 'Primary Aspect', 'Movement Dynamics & Pose Keyframes', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(22, '22. VFX Artist', 'Visual & Aesthetic (Medium)', 'Designs visual feedback systems, including magical elements, explosions, sword slashes, footprints, blood splatters, and environmental weather systems.', 'text-blue-400', 'border-blue-500', 'Core Impact', 'Particle systems, dynamic fluid simulations, hit impacts', 'Primary Aspect', 'Particle Systems & Spell Effects', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(23, '23. UI/UX Designer', 'Visual & Interface (Medium)', 'Maps player menus, inventories, HUD layouts, and visual indicators. Focuses on intuitive player interaction loops and visual feedback consistency.', 'text-fuchsia-400', 'border-fuchsia-500', 'Core Impact', 'Menu wireframes, icon designs, interactive screen flows', 'Primary Aspect', 'Interface Layouts & Player Interaction Flow', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(24, '24. Narrative Designer', 'Design & Narrative (Medium)', 'Acts as the liaison between programming and writing. Translates quest scripts and lore events into playable game mechanics and player choices.', 'text-emerald-400', 'border-emerald-500', 'Core Impact', 'Quest logic structures, dialogue choice nodes, logs', 'Primary Aspect', 'Quest Triggers & Branching Options', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(25, '25. Sound Designer', 'Sound & Audio (Medium)', 'Generates, edits, and mixes all sound effects, interface clicks, weapon fire sounds, footsteps, and atmospheric ambient cues.', 'text-cyan-400', 'border-cyan-500', 'Core Impact', 'Sound effect synthesis, audio mastering, ambient mixing', 'Primary Aspect', 'SFX Creation & Ambient Mixing', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(26, '26. Game Producer', 'Production & Operations (Medium)', 'Manages development sprints, facilitates Scrum team meetings, removes blockers, and monitors daily tasks for specific sub-teams.', 'text-orange-400', 'border-orange-500', 'Core Impact', 'Sprint tracking, task assignments, blockers clearing', 'Primary Aspect', 'Agile/Scrum & Sprint Execution', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(27, '27. QA Test Lead', 'Stability & Quality (Medium)', 'Designs test plans and coordinates playtests. Directs QA teams on stress testing, hardware compatibility testing, and bug report guidelines.', 'text-rose-400', 'border-rose-500', 'Core Impact', 'Test suite matrix, QA timelines, regression sign-offs', 'Primary Aspect', 'Test Matrix, Sign-offs & Quality Gates', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(28, '28. Physics Programmer', 'Engineering & Logic (Medium)', 'Implements and customizes collision detection, ragdoll systems, vehicle handling, rope physics, and destructible environments.', 'text-indigo-400', 'border-indigo-500', 'Core Impact', 'Collision response logic, destructibles, vehicle rigs', 'Primary Aspect', 'Collision Simulation & Rigid Body Physics', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(29, '29. Concept Artist', 'Visual & Styling (Medium)', 'Illustrates initial designs of environments, weapon blueprints, character garments, and keyframes to define visual targets.', 'text-pink-400', 'border-pink-500', 'Core Impact', 'Styling blueprints, visual targets, mood paintings', 'Primary Aspect', 'Style Blueprints & Visual Target Art', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(30, '30. Texture / Material Artist', 'Visual & Aesthetic (Medium)', 'Authors realistic or stylized materials (such as dirt, metal, skin, fabric) using Substance tools. Crucial for dynamic surface lighting responses.', 'text-purple-400', 'border-purple-500', 'Core Impact', 'PBR material sets, normal maps, roughness maps', 'Primary Aspect', 'PBR Material Creation & Surface Detailing', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(31, '31. Lighting Artist', 'Visual & Aesthetic (Medium)', 'Configures direct lights, skybox reflections, global illumination bakes, and post-processing volumes. Highly critical for cinematic mood and performance.', 'text-purple-400', 'border-purple-500', 'Core Impact', 'Light bakes, sky reflections, post-processing colors', 'Primary Aspect', 'Visual Mood, Light Bakes & Color Grading', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(32, '32. Narrative Writer', 'Design & Narrative (Medium)', 'Drafts spoken dialogue, item description lore texts, UI quest summaries, and in-game lore collectibles. Essential for world-building.', 'text-emerald-400', 'border-emerald-500', 'Core Impact', 'Written scripts, lore records, flavor text lines', 'Primary Aspect', 'Dialogue Scripts & World Lore Text', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(33, '33. Combat Designer', 'Design & Balance (Medium)', 'Balances weapon damage curves, reload timers, hit detection frames, dodge parameters, enemy attack windups, and defensive stats.', 'text-emerald-400', 'border-emerald-500', 'Core Impact', 'Hitboxes, frame timing data, armor mitigations', 'Primary Aspect', 'Frame Timing, Hitboxes & Combat Balance', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(34, '34. UI Programmer', 'Engineering & Interface (Medium)', 'Bridges UI layouts to core game systems. Codes input response layers, dynamic inventories, map coordinates, and save-game interfaces.', 'text-indigo-400', 'border-indigo-500', 'Core Impact', 'Inventory systems backend, HUD binding logic', 'Primary Aspect', 'HUD Data Binding & Interactive Menus', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(35, '35. Tools Programmer', 'Engineering & Pipeline (Medium)', 'Builds custom asset editors, localization utilities, level design tools, and asset management setups to boost team speed.', 'text-indigo-400', 'border-indigo-500', 'Core Impact', 'Custom viewport tools, asset converters, localization scripts', 'Primary Aspect', 'Editor Customization & Development Utilities', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(36, '36. Backend Database Developer', 'Engineering & Server (Medium)', 'Designs scalable databases to track player inventories, microtransaction ledgers, and matchmaking statistics. Key for live-service games.', 'text-indigo-400', 'border-indigo-500', 'Core Impact', 'Player profile data saves, trade security protocols', 'Primary Aspect', 'SQL/NoSQL Databases & Player Profile Saves', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(37, '37. Build & Release Engineer', 'Engineering & DevOps (Low)', 'Configures automated build compilation tracks (CI/CD). Automates compilation distributions to target platforms and tests packages.', 'text-indigo-400', 'border-indigo-500', 'Core Impact', 'CI/CD script pipelines, build deployment tracks', 'Primary Aspect', 'CI/CD Automations & Build Compilation Packages', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(38, '38. QA Automation Engineer', 'Stability & Testing (Low)', 'Writes unit tests and regression scripts to check level loads, test physics anomalies, and detect memory leaks automatically.', 'text-rose-400', 'border-rose-500', 'Core Impact', 'Memory leakage checks, level test suites scripts', 'Primary Aspect', 'Automation Scripts & Regression Testing', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(39, '39. Music Composer', 'Sound & Composition (Low)', 'Writes scores, themes, and ambient backdrops. Adapts arrangements to state-based player tension systems.', 'text-cyan-400', 'border-cyan-500', 'Core Impact', 'Dynamic ambient musical stems, character themes', 'Primary Aspect', 'Orchestration & Dynamic Music Stems', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(40, '40. Voice Director', 'Sound & Performance (Low)', 'Directs voice actors on set. Manages script accents, emotional delivery, and matches character designs.', 'text-cyan-400', 'border-cyan-500', 'Core Impact', 'Voice performance takes, emotional delivery', 'Primary Aspect', 'Voice Casting & Acting Direction', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(41, '41. QA Manual Tester', 'Stability & Verification (Low)', 'Tests game releases manually, looking for UI bugs, collision issues, and mechanics issues. Essential for baseline stability.', 'text-rose-400', 'border-rose-500', 'Core Impact', 'Defect reproduction details, UI audits, collision tests', 'Primary Aspect', 'Collision Auditing & Bug Reproduction Testing', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(42, '42. Localization Producer', 'Production & Operations (Low)', 'Coordinates translation agencies and checks text lengths inside UI boxes across various languages.', 'text-orange-400', 'border-orange-500', 'Core Impact', 'Multi-language font sets, localized script books', 'Primary Aspect', 'Translation Tracking & UI Text Fitting', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(43, '43. User Researcher', 'Design & Validation (Low)', 'Moderates playtest sessions. Gathers player data, records feedback, and finds navigation roadblocks.', 'text-emerald-400', 'border-emerald-500', 'Core Impact', 'Player eye-tracking surveys, roadblock heatmaps', 'Primary Aspect', 'Playtest Moderation & Roadblock Tracking', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(44, '44. Live Operations Manager', 'Operations & Events (Low)', 'Oversees content updates, season transitions, and events for online live-service games.', 'text-orange-400', 'border-orange-500', 'Core Impact', 'Event scheduling, calendar updates, live updates', 'Primary Aspect', 'Live Updates & Live-Service Calendars', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(45, '45. Data Analyst', 'Operations & Telemetry (Low)', 'Analyzes telemetric player data to map difficulty walls, item utility spikes, and find economic imbalances.', 'text-orange-400', 'border-orange-500', 'Core Impact', 'Level completion statistics, dynamic balancing charts', 'Primary Aspect', 'Player Metric Telemetry & Balancing Analysis', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(46, '46. Marketing Manager', 'Publishing & Marketing (Low)', 'Designs storefront pages, coordinates trailers, and builds release campaigns to reach wider player audiences.', 'text-yellow-400', 'border-yellow-500', 'Core Impact', 'Trailer promotions, storefront assets, PR plans', 'Primary Aspect', 'Storefront Promotions & Release Campaigns', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(47, '47. Community Lead', 'Publishing & Engagement (Low)', 'Handles public interactions, Discord updates, and relays player feedback to development teams.', 'text-yellow-400', 'border-yellow-500', 'Core Impact', 'Public updates, Discord moderator circles, feedback reports', 'Primary Aspect', 'Discord Moderation & Player Feedbacks', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(48, '48. DevOps Engineer', 'Engineering & Infrastructure (Low)', 'Manages server scaling, monitors matchmaker health, and schedules cloud compute backups.', 'text-indigo-400', 'border-indigo-500', 'Core Impact', 'Matchmaker auto-scaling, cloud backup systems', 'Primary Aspect', 'Cloud Infrastructure & Auto-scaling', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(49, '49. Sound Foley Artist', 'Sound & Audio (Low)', 'Records physical sound effects (footsteps on grass, clothing rustles) to match gameplay animations.', 'text-cyan-400', 'border-cyan-500', 'Core Impact', 'Foley recordings, texture sound effects sets', 'Primary Aspect', 'Foley Studio Recording & SFX Synthesis', '2026-07-10 01:21:04', '2026-07-10 01:21:04'),
	(50, '50. Game Writer', 'Design & Narrative (Low)', 'Drafts character biographies, side quest dialogue, in-world books, and historical background lore files.', 'text-emerald-400', 'border-emerald-500', 'Core Impact', 'Character backgrounds, side script drafts, lore codexes', 'Primary Aspect', 'Lore Codexes & Script Drafting', '2026-07-10 01:21:04', '2026-07-10 01:21:04');

-- Dumping structure for table gamedev-camsur.contact_messages
CREATE TABLE IF NOT EXISTS `contact_messages` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pronouns` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mobile_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `purpose` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pending',
  `rating` tinyint unsigned DEFAULT NULL,
  `resolution_comment` text COLLATE utf8mb4_unicode_ci,
  `is_flagged` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table gamedev-camsur.contact_messages: ~0 rows (approximately)

-- Dumping structure for table gamedev-camsur.contact_message_replies
CREATE TABLE IF NOT EXISTS `contact_message_replies` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `contact_message_id` bigint unsigned NOT NULL,
  `parent_reply_id` bigint unsigned DEFAULT NULL,
  `reply_to_original` tinyint(1) NOT NULL DEFAULT '0',
  `reply_mode` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'both',
  `user_id` bigint unsigned DEFAULT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_flagged` tinyint(1) NOT NULL DEFAULT '0',
  `attachment_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `attachment_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `contact_message_replies_contact_message_id_foreign` (`contact_message_id`),
  KEY `contact_message_replies_parent_reply_id_foreign` (`parent_reply_id`),
  KEY `contact_message_replies_user_id_foreign` (`user_id`),
  CONSTRAINT `contact_message_replies_contact_message_id_foreign` FOREIGN KEY (`contact_message_id`) REFERENCES `contact_messages` (`id`) ON DELETE CASCADE,
  CONSTRAINT `contact_message_replies_parent_reply_id_foreign` FOREIGN KEY (`parent_reply_id`) REFERENCES `contact_message_replies` (`id`) ON DELETE CASCADE,
  CONSTRAINT `contact_message_replies_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table gamedev-camsur.contact_message_replies: ~0 rows (approximately)

-- Dumping structure for table gamedev-camsur.direct_messages
CREATE TABLE IF NOT EXISTS `direct_messages` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `sender_id` bigint unsigned NOT NULL,
  `receiver_id` bigint unsigned NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `attachment_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `attachment_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_flagged` tinyint(1) NOT NULL DEFAULT '0',
  `is_read` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `direct_messages_sender_id_foreign` (`sender_id`),
  KEY `direct_messages_receiver_id_foreign` (`receiver_id`),
  CONSTRAINT `direct_messages_receiver_id_foreign` FOREIGN KEY (`receiver_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `direct_messages_sender_id_foreign` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table gamedev-camsur.direct_messages: ~0 rows (approximately)

-- Dumping structure for table gamedev-camsur.failed_jobs
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table gamedev-camsur.failed_jobs: ~0 rows (approximately)

-- Dumping structure for table gamedev-camsur.friendships
CREATE TABLE IF NOT EXISTS `friendships` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `friend_id` bigint unsigned NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `friendships_user_id_friend_id_unique` (`user_id`,`friend_id`),
  KEY `friendships_friend_id_foreign` (`friend_id`),
  CONSTRAINT `friendships_friend_id_foreign` FOREIGN KEY (`friend_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `friendships_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table gamedev-camsur.friendships: ~0 rows (approximately)

-- Dumping structure for table gamedev-camsur.group_chats
CREATE TABLE IF NOT EXISTS `group_chats` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_by` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `group_chats_created_by_foreign` (`created_by`),
  CONSTRAINT `group_chats_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table gamedev-camsur.group_chats: ~0 rows (approximately)

-- Dumping structure for table gamedev-camsur.group_chat_members
CREATE TABLE IF NOT EXISTS `group_chat_members` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `group_chat_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `group_chat_members_group_chat_id_foreign` (`group_chat_id`),
  KEY `group_chat_members_user_id_foreign` (`user_id`),
  CONSTRAINT `group_chat_members_group_chat_id_foreign` FOREIGN KEY (`group_chat_id`) REFERENCES `group_chats` (`id`) ON DELETE CASCADE,
  CONSTRAINT `group_chat_members_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table gamedev-camsur.group_chat_members: ~0 rows (approximately)

-- Dumping structure for table gamedev-camsur.group_chat_messages
CREATE TABLE IF NOT EXISTS `group_chat_messages` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `group_chat_id` bigint unsigned NOT NULL,
  `sender_id` bigint unsigned NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `attachment_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `attachment_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_flagged` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `group_chat_messages_group_chat_id_foreign` (`group_chat_id`),
  KEY `group_chat_messages_sender_id_foreign` (`sender_id`),
  CONSTRAINT `group_chat_messages_group_chat_id_foreign` FOREIGN KEY (`group_chat_id`) REFERENCES `group_chats` (`id`) ON DELETE CASCADE,
  CONSTRAINT `group_chat_messages_sender_id_foreign` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table gamedev-camsur.group_chat_messages: ~0 rows (approximately)

-- Dumping structure for table gamedev-camsur.id_cards
CREATE TABLE IF NOT EXISTS `id_cards` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `id_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `first_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `middle_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dob` date NOT NULL,
  `permanent_address` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `current_address` text COLLATE utf8mb4_unicode_ci,
  `gender` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `age` int NOT NULL,
  `id_picture` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `validity_date` date NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `class` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `batch_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `student_phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `emergency_contact_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `emergency_contact_phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_cards_id_number_unique` (`id_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table gamedev-camsur.id_cards: ~0 rows (approximately)

-- Dumping structure for table gamedev-camsur.jobs
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table gamedev-camsur.jobs: ~0 rows (approximately)

-- Dumping structure for table gamedev-camsur.job_batches
CREATE TABLE IF NOT EXISTS `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table gamedev-camsur.job_batches: ~0 rows (approximately)

-- Dumping structure for table gamedev-camsur.migrations
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table gamedev-camsur.migrations: ~28 rows (approximately)
INSERT IGNORE INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(73, '0001_01_01_000000_create_users_table', 1),
	(74, '0001_01_01_000001_create_cache_table', 1),
	(75, '0001_01_01_000002_create_jobs_table', 1),
	(76, '2026_06_19_072135_create_contact_messages_table', 1),
	(77, '2026_06_20_022817_create_careers_table', 1),
	(78, '2026_06_20_074910_add_users_level_to_users_table', 1),
	(79, '2026_06_20_074917_create_activity_logs_table', 1),
	(80, '2026_06_20_085821_create_id_cards_table', 1),
	(81, '2026_06_22_004133_create_calendar_events_table', 1),
	(82, '2026_06_22_004138_create_announcements_table', 1),
	(83, '2026_06_22_004142_create_student_board_posts_table', 1),
	(84, '2026_06_22_035836_add_new_fields_to_id_cards_table', 1),
	(85, '2026_06_23_000000_create_teacher_deployments_table', 1),
	(86, '2026_06_23_000001_create_contact_message_replies_table', 1),
	(87, '2026_06_23_000002_add_status_to_contact_messages_table', 1),
	(88, '2026_06_23_000003_update_contact_messages_tables', 1),
	(89, '2026_06_23_000004_add_parent_reply_to_contact_message_replies_table', 1),
	(90, '2026_06_23_000005_make_user_id_nullable_in_contact_message_replies_table', 1),
	(91, '2026_06_26_090051_add_avatar_and_create_friends_and_messages_tables', 1),
	(92, '2026_06_26_100000_add_poll_fields_to_announcements_and_student_board_posts', 1),
	(93, '2026_06_26_110000_add_can_delete_users_to_users_table', 1),
	(94, '2026_06_27_031757_add_is_spotlight_to_student_board_posts_table', 1),
	(95, '2026_06_27_032602_add_media_capabilities_and_archive_fields', 1),
	(96, '2026_06_27_050000_create_group_chats_tables', 1),
	(97, '2026_06_27_051000_add_is_read_to_direct_messages_table', 1),
	(98, '2026_07_06_003901_create_admissions_table', 1),
	(99, '2026_07_06_011438_add_can_manage_admissions_to_users_table', 1),
	(100, '2026_07_06_022818_create_assessment_questions_table', 1);

-- Dumping structure for table gamedev-camsur.password_reset_tokens
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table gamedev-camsur.password_reset_tokens: ~0 rows (approximately)

-- Dumping structure for table gamedev-camsur.sessions
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table gamedev-camsur.sessions: ~0 rows (approximately)

-- Dumping structure for table gamedev-camsur.student_board_posts
CREATE TABLE IF NOT EXISTS `student_board_posts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `category` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `author` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `author_initials` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `poll_question` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `poll_options` json DEFAULT NULL,
  `poll_votes` json DEFAULT NULL,
  `is_spotlight` tinyint(1) NOT NULL DEFAULT '0',
  `media` json DEFAULT NULL,
  `is_archived` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `student_board_posts_user_id_foreign` (`user_id`),
  CONSTRAINT `student_board_posts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table gamedev-camsur.student_board_posts: ~4 rows (approximately)
INSERT IGNORE INTO `student_board_posts` (`id`, `category`, `date`, `title`, `content`, `author`, `author_initials`, `user_id`, `created_at`, `updated_at`, `poll_question`, `poll_options`, `poll_votes`, `is_spotlight`, `media`, `is_archived`) VALUES
	(1, 'achievement', 'June 19, 2026', 'Student Team "PixelQuest" Wins National Game Jam', 'Our very own student team secured 1st Place with their climate awareness puzzle game "Rising Tides", featuring beautiful hand-drawn sprites and intuitive gameplay mechanics.', 'Jose Rizal Jr.', 'JR', NULL, '2026-07-10 01:21:04', '2026-07-10 01:21:04', NULL, NULL, NULL, 0, NULL, 0),
	(2, 'happening', 'June 15, 2026', 'Weekly Multiplayer Playtest Sessions Launched', 'Every Friday afternoon, students gather to playtest each other\'s multiplayer projects. It is a fantastic opportunity to gather real feedback, squash bugs, and bond as creators.', 'Clarissa Cruz', 'CC', NULL, '2026-07-10 01:21:04', '2026-07-10 01:21:04', NULL, NULL, NULL, 0, NULL, 0),
	(3, 'achievement', 'June 05, 2026', 'Indie Release Highlight: "Anito Realms" on Steam', 'Graduate student Alex Santos successfully launched his mythological action-adventure game on Steam, earning positive reviews and community praise in its early access phase.', 'Alex Santos', 'AS', NULL, '2026-07-10 01:21:04', '2026-07-10 01:21:04', NULL, NULL, NULL, 0, NULL, 0),
	(4, 'happening', 'May 28, 2026', 'Alumni Mentor Program Kickoff Session', 'Previous graduates who are now working in the industry returned to share insights, code reviews, and project feedback with the new batch of Basic Course students.', 'Sarah Jenkins', 'SJ', NULL, '2026-07-10 01:21:04', '2026-07-10 01:21:04', NULL, NULL, NULL, 0, NULL, 0);

-- Dumping structure for table gamedev-camsur.teacher_deployments
CREATE TABLE IF NOT EXISTS `teacher_deployments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `purpose` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `teacher_deployments_user_id_purpose_unique` (`user_id`,`purpose`),
  CONSTRAINT `teacher_deployments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table gamedev-camsur.teacher_deployments: ~0 rows (approximately)

-- Dumping structure for table gamedev-camsur.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `mobile_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `users_level` int NOT NULL DEFAULT '3',
  `can_delete_users` tinyint(1) NOT NULL DEFAULT '0',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `can_post_calendar` tinyint(1) NOT NULL DEFAULT '0',
  `can_post_announcement` tinyint(1) NOT NULL DEFAULT '0',
  `can_post_student_board` tinyint(1) NOT NULL DEFAULT '0',
  `can_manage_admissions` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_username_unique` (`username`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table gamedev-camsur.users: ~2 rows (approximately)
INSERT IGNORE INTO `users` (`id`, `name`, `username`, `email`, `email_verified_at`, `mobile_number`, `avatar`, `password`, `users_level`, `can_delete_users`, `remember_token`, `created_at`, `updated_at`, `can_post_calendar`, `can_post_announcement`, `can_post_student_board`, `can_manage_admissions`) VALUES
	(1, 'Developer', 'developer', 'developer@example.com', '2026-07-10 01:21:03', '09123456789', NULL, '$2y$12$UZgpAPC0nwQBjjTE3T1KqegOxi91PMURaLcslR04D6umLbwRb1cuy', 0, 0, 'DQB6xlQnFL', '2026-07-10 01:21:04', '2026-07-10 01:21:04', 0, 0, 0, 0),
	(2, 'Admin', 'admin', 'admin@example.com', '2026-07-10 01:21:04', '09987654321', NULL, '$2y$12$UvVlCAeK2YTMqDSUbydE1.hJz0HtwFFJ6wDlqh2CgPTS6FJmsrSZa', 1, 0, 'ad28y4csZt', '2026-07-10 01:21:04', '2026-07-10 01:21:04', 0, 0, 0, 0);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
