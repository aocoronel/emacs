(defun rc/fossil--repository-p (file)
  "Return non-nil when FILE is a Fossil repository."
    (and (file-regular-p file)
       (string-suffix-p ".fossil" file t)))

(defun rc/fossil-close ()
  (interactive)
  (rc/cmd "fossil" "close"))

(defun rc/fossil-ui ()
  (interactive)
  (message "Running fossil ui")
  (rc/cmd "fossil" "ui"))

(defun rc/fossil-open ()
  "Choose a Fossil repository from ~/fossil/ and open it here."
  (interactive)
  (let* ((repository-dir (expand-file-name fossil-directory))
         (repository
          (read-file-name
           "Open Fossil repository: "
           repository-dir
           nil
           t
           nil
           #'rc/fossil--repository-p))
         (force
          (and (not (directory-empty-p default-directory))
               (y-or-n-p "Current directory is not empty. Do you want to force open? "))))
    (message "%s"
             (rc/cmd "fossil"
                     "open"
                     (when force "-f")
                     (expand-file-name repository)))))
