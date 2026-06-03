/* Task 1 
User Upcoming Events 
Show a list of all upcoming events a user is registered for in their city, sorted by date. */
SELECT u.full_name,e.title,e.city,
       e.start_date
FROM Users u
JOIN Registrations r
ON u.user_id = r.user_id
JOIN Events e
ON r.event_id = e.event_id
WHERE e.status = 'upcoming'
AND u.city = e.city
ORDER BY e.start_date;
 
 /* Task 2
Top Rated Events 
Identify events with the highest average rating, considering only those that have received at 
least 10 feedback submissions. */

SELECT e.title,AVG(f.rating) AS avg_rating,COUNT(f.feedback_id) AS total_feedback
FROM Events e
JOIN Feedback f
ON e.event_id = f.event_id
GROUP BY e.event_id, e.title
HAVING COUNT(f.feedback_id) >= 10
ORDER BY avg_rating DESC;

/* Task 3
Inactive Users 
Retrieve users who have not registered for any events in the last 90 days. */
SELECT *
FROM Users
WHERE user_id NOT IN (
    SELECT DISTINCT user_id
    FROM Registrations
    WHERE registration_date >= CURDATE() - INTERVAL 90 DAY
);

/* Task 4 
Peak Session Hours 
Count how many sessions are scheduled between 10 AM to 12 PM for each event. */
SELECT e.title,
       COUNT(s.session_id) AS peak_sessions
FROM Events e
JOIN Sessions s
ON e.event_id = s.event_id
WHERE TIME(s.start_time) BETWEEN '10:00:00' AND '12:00:00'
GROUP BY e.event_id, e.title;

/* task 5
Most Active Cities 
List the top 5 cities with the highest number of distinct user registrations. */
SELECT u.city,
       COUNT(DISTINCT r.user_id) AS total_users
FROM Users u
JOIN Registrations r
ON u.user_id = r.user_id
GROUP BY u.city
ORDER BY total_users DESC
LIMIT 5;

/* Task 6
Event Resource Summary 
Generate a report showing the number of resources (PDFs, images, links) uploaded for each 
event. */
SELECT e.title,
       r.resource_type,
       COUNT(r.resource_id) AS total_resources
FROM Events e
JOIN Resources r
ON e.event_id = r.event_id
GROUP BY e.title, r.resource_type;

/* Task 7
Low Feedback Alerts 
List all users who gave feedback with a rating less than 3, along with their comments and 
associated event names.  */
SELECT u.full_name,
       e.title AS event_name,
       f.rating,
       f.comments
FROM Feedback f
JOIN Users u
ON f.user_id = u.user_id
JOIN Events e
ON f.event_id = e.event_id
WHERE f.rating < 3;

/* Task 8 
Sessions per Upcoming Event 
Display all upcoming events with the count of sessions scheduled for them.  */
SELECT e.title,
       COUNT(s.session_id) AS total_sessions
FROM Events e
LEFT JOIN Sessions s
ON e.event_id = s.event_id
WHERE e.status = 'upcoming'
GROUP BY e.event_id, e.title;

/* Task 9
Organizer Event Summary 
For each event organizer, show the number of events created and their current status 
(upcoming, completed, cancelled).  */
SELECT u.full_name AS organizer,
       e.status,
       COUNT(e.event_id) AS total_events
FROM Users u
JOIN Events e
ON u.user_id = e.organizer_id
GROUP BY u.full_name, e.status;

/* Task 10
Feedback Gap 
Identify events that had registrations but received no feedback at all. */
-- Events with registrations but no feedback

SELECT e.title
FROM Events e
JOIN Registrations r
ON e.event_id = r.event_id
LEFT JOIN Feedback f
ON e.event_id = f.event_id
WHERE f.feedback_id IS NULL
GROUP BY e.event_id, e.title;

/* Task 11
Daily New User Count 
Find the number of users who registered each day in the last 7 days. */
-- Users registered in last 7 days

SELECT registration_date,
       COUNT(user_id) AS total_users
FROM Users
WHERE registration_date >= CURDATE() - INTERVAL 7 DAY
GROUP BY registration_date
ORDER BY registration_date;

/* Task 12
Event with Maximum Sessions 
List the event(s) with the highest number of sessions. */
-- Event(s) having highest sessions

SELECT e.title,
       COUNT(s.session_id) AS total_sessions
FROM Events e
JOIN Sessions s
ON e.event_id = s.event_id
GROUP BY e.event_id, e.title
HAVING COUNT(s.session_id) = (
    SELECT MAX(session_count)
    FROM (
        SELECT COUNT(session_id) AS session_count
        FROM Sessions
        GROUP BY event_id
    ) AS temp
);

/* Task 13
Average Rating per City 
Calculate the average feedback rating of events conducted in each city.*/
-- Average event rating city-wise

SELECT e.city,
       AVG(f.rating) AS avg_rating
FROM Events e
JOIN Feedback f
ON e.event_id = f.event_id
GROUP BY e.city;

/* Task 14
Most Registered Events 
List top 3 events based on the total number of user registrations. */
-- Top 3 events by registrations

SELECT e.title,
       COUNT(r.registration_id) AS total_registrations
FROM Events e
JOIN Registrations r
ON e.event_id = r.event_id
GROUP BY e.event_id, e.title
ORDER BY total_registrations DESC
LIMIT 3;

/* Task 15
Event Session Time Conflict 
Identify overlapping sessions within the same event (i.e., session start and end times that 
conflict). */
-- Overlapping sessions in same event

SELECT s1.event_id,
       s1.title AS session_1,
       s2.title AS session_2
FROM Sessions s1
JOIN Sessions s2
ON s1.event_id = s2.event_id
AND s1.session_id < s2.session_id
AND s1.start_time < s2.end_time
AND s1.end_time > s2.start_time;

/* Task 16
Unregistered Active Users 
Find users who created an account in the last 30 days but haven’t registered for any events. */
-- Users registered recently but no event registration

SELECT *
FROM Users u
LEFT JOIN Registrations r
ON u.user_id = r.user_id
WHERE u.registration_date >= CURDATE() - INTERVAL 30 DAY
AND r.registration_id IS NULL;

/* Task 17
Multi-Session Speakers 
Identify speakers who are handling more than one session across all events. */
-- Speakers handling multiple sessions

SELECT speaker_name,
       COUNT(session_id) AS total_sessions
FROM Sessions
GROUP BY speaker_name
HAVING COUNT(session_id) > 1;

/* Task 18
Resource Availability Check 
List all events that do not have any resources uploaded. */
-- Events without resources

SELECT e.title
FROM Events e
LEFT JOIN Resources r
ON e.event_id = r.event_id
WHERE r.resource_id IS NULL;

/* Task 19
Completed Events with Feedback Summary 
For completed events, show total registrations and average feedback rating. */
-- Completed events with registrations and ratings

SELECT e.title,
       COUNT(DISTINCT r.registration_id) AS total_registrations,
       AVG(f.rating) AS avg_rating
FROM Events e
LEFT JOIN Registrations r
ON e.event_id = r.event_id
LEFT JOIN Feedback f
ON e.event_id = f.event_id
WHERE e.status = 'completed'
GROUP BY e.event_id, e.title;

/* Task 20
User Engagement Index 
For each user, calculate how many events they attended and how many feedbacks they 
submitted. */
-- Events attended and feedback count per user

SELECT u.full_name,
       COUNT(DISTINCT r.event_id) AS events_attended,
       COUNT(DISTINCT f.feedback_id) AS feedbacks_submitted
FROM Users u
LEFT JOIN Registrations r
ON u.user_id = r.user_id
LEFT JOIN Feedback f
ON u.user_id = f.user_id
GROUP BY u.user_id, u.full_name;

/* Task 21
Top Feedback Providers 
List top 5 users who have submitted the most feedback entries. */
-- Top 5 feedback providers

SELECT u.full_name,
       COUNT(f.feedback_id) AS total_feedbacks
FROM Users u
JOIN Feedback f
ON u.user_id = f.user_id
GROUP BY u.user_id, u.full_name
ORDER BY total_feedbacks DESC
LIMIT 5;

/* Task 22
Duplicate Registrations Check 
Detect if a user has been registered more than once for the same event. */
-- Users registered multiple times for same event

SELECT user_id,
       event_id,
       COUNT(*) AS duplicate_count
FROM Registrations
GROUP BY user_id, event_id
HAVING COUNT(*) > 1;

/* Task 23
Registration Trends 
Show a month-wise registration count trend over the past 12 months. */
-- Month-wise registrations for last 12 months

SELECT DATE_FORMAT(registration_date, '%Y-%m') AS month,
       COUNT(registration_id) AS total_registrations
FROM Registrations
WHERE registration_date >= CURDATE() - INTERVAL 12 MONTH
GROUP BY month
ORDER BY month;

/* Task 24
Average Session Duration per Event 
Compute the average duration (in minutes) of sessions in each event. */
-- Average session duration in minutes

SELECT e.title,
       AVG(TIMESTAMPDIFF(MINUTE, s.start_time, s.end_time))
       AS avg_session_duration
FROM Events e
JOIN Sessions s
ON e.event_id = s.event_id
GROUP BY e.event_id, e.title;

/* Task 25
Events Without Sessions 
List all events that currently have no sessions scheduled under them. */
-- Events having no sessions

SELECT e.title
FROM Events e
LEFT JOIN Sessions s
ON e.event_id = s.event_id
WHERE s.session_id IS NULL;


