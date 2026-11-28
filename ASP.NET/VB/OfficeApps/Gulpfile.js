/// <binding ProjectOpened="watchScss" />
var gulp = require('gulp'),
    sass = require('gulp-sass')(require('sass')),
    plumber = require('gulp-plumber'),
    path = require('path');
var scssPaths = [
    "./Content/**/*.scss",
    "./Apps/**/*.scss"
];
var cssDestPath = ".";
const script_destination = path.resolve("./TabletViewer");
const vendorFiles = [
    { base: 'jquery/dist', files: ['jquery.min.js'] }
];
function copyFrom(baseDir, files) {
    const absoluteBase = path.join('node_modules', baseDir);
    const src = files.map(f => path.join(absoluteBase, f));
    return gulp.src(src, {
        base: absoluteBase,
        allowEmpty: true
    })
        .pipe(gulp.dest(script_destination));
}

gulp.task("compileScss", (callback) => {
    gulp.src(scssPaths)
    return gulp.src(scssPaths, { allowEmpty: true })
        .pipe(plumber())
        .pipe(sass().on("error", sass.logError))
        .pipe(gulp.dest(file => file.base))
        .on('end', callback);
});

gulp.task("watchScss", function() {
    gulp.watch(scssPaths, ["compileScss"]);
});

gulp.task('move_scripts',
    gulp.series(
        ...vendorFiles.map(item => {
            const taskFn = () => copyFrom(item.base, item.files);
            taskFn.displayName = `move_scripts:${item.base}`;
            return taskFn;
        })
    )
);
