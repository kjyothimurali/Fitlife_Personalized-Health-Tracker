CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (

    profile_id INT AUTO_INCREMENT PRIMARY KEY,

    user_id INT NOT NULL UNIQUE,

    age INT,

    gender ENUM(
        'Male',
        'Female',
        'Other'
    ),

    height_cm DECIMAL(5,2),

    weight_kg DECIMAL(5,2),

    activity_level ENUM(
        'Sedentary',
        'Light',
        'Moderate',
        'Active',
        'Very Active'
    ),

    fitness_goal ENUM(
        'Weight Loss',
        'Weight Gain',
        'Maintain Weight',
        'Muscle Gain'
    ),

    updated_at TIMESTAMP
    DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_profile_user
    FOREIGN KEY(user_id)
    REFERENCES users(user_id)
    ON DELETE CASCADE
);
CREATE TABLE water_intake (

    water_id INT AUTO_INCREMENT PRIMARY KEY,

    user_id INT NOT NULL,

    amount_ml INT NOT NULL,

    intake_time DATETIME
    DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_water_user
    FOREIGN KEY(user_id)
    REFERENCES users(user_id)
    ON DELETE CASCADE
);
CREATE TABLE sleep_records (

    sleep_id INT AUTO_INCREMENT PRIMARY KEY,

    user_id INT NOT NULL,

    sleep_time DATETIME NOT NULL,

    wake_time DATETIME NOT NULL,

    duration_hours DECIMAL(4,2),

    sleep_quality ENUM(
        'Poor',
        'Average',
        'Good',
        'Excellent'
    ),

    created_at TIMESTAMP
    DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_sleep_user
    FOREIGN KEY(user_id)
    REFERENCES users(user_id)
    ON DELETE CASCADE
);
CREATE TABLE exercises (

    exercise_id INT AUTO_INCREMENT PRIMARY KEY,

    user_id INT NOT NULL,

    exercise_name VARCHAR(100) NOT NULL,

    duration_minutes INT NOT NULL,

    calories_burned DECIMAL(6,2),

    exercise_date DATE,

    created_at TIMESTAMP
    DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_exercise_user
    FOREIGN KEY(user_id)
    REFERENCES users(user_id)
    ON DELETE CASCADE
);
CREATE TABLE nutrition_logs (

    nutrition_id INT AUTO_INCREMENT PRIMARY KEY,

    user_id INT NOT NULL,

    meal_type ENUM(
        'Breakfast',
        'Lunch',
        'Dinner',
        'Snack'
    ),

    food_name VARCHAR(150),

    calories DECIMAL(6,2),

    protein DECIMAL(6,2),

    carbohydrates DECIMAL(6,2),

    fat DECIMAL(6,2),

    meal_time DATETIME
    DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_nutrition_user
    FOREIGN KEY(user_id)
    REFERENCES users(user_id)
    ON DELETE CASCADE
);
CREATE TABLE bmi_history (

    bmi_id INT AUTO_INCREMENT PRIMARY KEY,

    user_id INT NOT NULL,

    height_cm DECIMAL(5,2),

    weight_kg DECIMAL(5,2),

    bmi DECIMAL(5,2),

    category VARCHAR(30),

    recorded_at DATETIME
    DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_bmi_user
    FOREIGN KEY(user_id)
    REFERENCES users(user_id)
    ON DELETE CASCADE
);
CREATE TABLE health_scores (

    score_id INT AUTO_INCREMENT PRIMARY KEY,

    user_id INT NOT NULL,

    hydration_score DECIMAL(5,2),

    sleep_score DECIMAL(5,2),

    exercise_score DECIMAL(5,2),

    nutrition_score DECIMAL(5,2),

    bmi_score DECIMAL(5,2),

    overall_score DECIMAL(5,2),

    calculated_at DATETIME
    DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_health_user
    FOREIGN KEY(user_id)
    REFERENCES users(user_id)
    ON DELETE CASCADE
);
CREATE TABLE disease_assessments (

    assessment_id INT AUTO_INCREMENT PRIMARY KEY,

    user_id INT NOT NULL,

    diabetes_risk ENUM(
        'Low',
        'Moderate',
        'High'
    ),

    hypertension_risk ENUM(
        'Low',
        'Moderate',
        'High'
    ),

    heart_disease_risk ENUM(
        'Low',
        'Moderate',
        'High'
    ),

    assessed_at DATETIME
    DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_disease_user
    FOREIGN KEY(user_id)
    REFERENCES users(user_id)
    ON DELETE CASCADE
);
CREATE TABLE daily_summary (

    summary_id INT AUTO_INCREMENT PRIMARY KEY,

    user_id INT NOT NULL,

    summary_date DATE NOT NULL,

    total_water_ml INT DEFAULT 0,

    sleep_hours DECIMAL(4,2) DEFAULT 0,

    exercise_minutes INT DEFAULT 0,

    calories_consumed DECIMAL(7,2) DEFAULT 0,

    health_score DECIMAL(5,2) DEFAULT 0,

    CONSTRAINT fk_summary_user
    FOREIGN KEY(user_id)
    REFERENCES users(user_id)
    ON DELETE CASCADE,

    CONSTRAINT unique_user_date
    UNIQUE(user_id, summary_date)
);