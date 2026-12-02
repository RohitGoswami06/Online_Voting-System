<header class="p-2 m-0 border-bottom sticky-top shadow-sm" style="background: white !important;">
    <div class="container-fluid">
        <div class="d-flex align-items-center justify-content-between position-relative">

            <div class="brand">
                <a href="#dashboard">
                    <img src="assets/logo/Website1_logo.jpg" alt="logo" style="height: 80px;">
                </a>
            </div>

            <div class="position-absolute start-50 translate-middle-x">
                <a href="#dashboard">
                    <img src="assets/logo/logo.png" alt="logo" style="height: 45px; width: auto;">
                </a>
            </div>

            <div class="d-flex align-items-center">
                <div class="dropdown">
                    <a href="#" class="d-block link-dark text-decoration-none dropdown-toggle"
                       id="dropdownUser1" data-bs-toggle="dropdown" aria-expanded="false">
                        <% String profilePic = (String) session.getAttribute("adminProfilePic"); %>
                        <img src="<%= profilePic != null ? request.getContextPath() + "/" + profilePic : "https://github.com/mdo.png" %>" alt="profile" width="32" height="32"
                             class="rounded-circle border">
                    </a>

                    <ul class="dropdown-menu dropdown-menu-end shadow" style="min-width: 280px;">
                        <li><h6 class="dropdown-header"><i class="bi bi-person-circle"></i> <%= session.getAttribute("adminEmail") %></h6></li>
                        <li><hr class="dropdown-divider"></li>
                        <li>
                            <a class="dropdown-item" href="#" onclick="event.preventDefault(); event.stopPropagation(); var t=document.getElementById('settingsTable'); t.style.display=t.style.display==='none'?'block':'none';">
                                <i class="bi bi-gear"></i> Settings <i class="bi bi-chevron-down" style="float:right;"></i>
                            </a>
                            <div id="settingsTable" style="display:none;">
                                <div class="px-3 py-1">
                                    <table class="table table-sm table-hover mt-1 mb-0">
                                        <tbody>
                                            <tr style="cursor:pointer;" onclick="document.getElementById('changePasswordModal').style.display='flex'">
                                                <td><i class="bi bi-key-fill text-warning"></i></td>
                                                <td>Change Password</td>
                                            </tr>
                                            <tr style="cursor:pointer;" onclick="document.getElementById('changePictureModal').style.display='flex'">
                                                <td><i class="bi bi-person-bounding-box text-primary"></i></td>
                                                <td>Change Profile Picture</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </li>
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item" href="logout.jsp"><i class="bi bi-box-arrow-right"></i> Logout</a></li>
                    </ul>
                </div>

            </div>

        </div>
    </div>
</header>

<!-- Change Password Modal -->
<div id="changePasswordModal" style="display:none; position:fixed; top:0; left:0; width:100%; height:100%; background:rgba(0,0,0,0.5); z-index:9999; align-items:center; justify-content:center;">
    <div class="card p-4" style="width:380px; border-radius:15px;">
        <h5 class="mb-3"><i class="bi bi-key-fill text-warning"></i> Change Password</h5>
        <form action="settings.jsp" method="POST">
            <input type="hidden" name="action" value="changePassword">
            <div class="mb-3">
                <label class="form-label">Current Password</label>
                <input type="password" name="currentPassword" class="form-control" required>
            </div>
            <div class="mb-3">
                <label class="form-label">New Password</label>
                <input type="password" name="newPassword" class="form-control" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Confirm New Password</label>
                <input type="password" name="confirmPassword" class="form-control" required>
            </div>
            <div class="d-flex gap-2">
                <button type="submit" class="btn btn-primary w-100"><i class="bi bi-check-circle"></i> Update</button>
                <button type="button" class="btn btn-secondary w-100" onclick="document.getElementById('changePasswordModal').style.display='none'">Cancel</button>
            </div>
        </form>
    </div>
</div>

<!-- Change Profile Picture Modal -->
<div id="changePictureModal" style="display:none; position:fixed; top:0; left:0; width:100%; height:100%; background:rgba(0,0,0,0.5); z-index:9999; align-items:center; justify-content:center;">
    <div class="card p-4" style="width:380px; border-radius:15px;">
        <h5 class="mb-3"><i class="bi bi-person-bounding-box text-primary"></i> Change Profile Picture</h5>
        <form action="settings.jsp" method="POST" enctype="multipart/form-data">
            <input type="hidden" name="action" value="changeProfilePic">
            <div class="text-center mb-3">
                <% String previewPic = (String) session.getAttribute("adminProfilePic"); %>
                <img src="<%= previewPic != null ? request.getContextPath() + "/" + previewPic : "https://github.com/mdo.png" %>" id="previewImg" width="80" height="80" class="rounded-circle border">
            </div>
            <div class="mb-3">
                <label class="form-label">Select Image</label>
                <input type="file" name="profilePicFile" class="form-control" accept="image/*" onchange="previewImage(this)" required>
                <small class="text-muted">Max size: 5MB (JPG, PNG, GIF)</small>
            </div>
            <div class="d-flex gap-2">
                <button type="submit" class="btn btn-primary w-100"><i class="bi bi-upload"></i> Upload</button>
                <button type="button" class="btn btn-secondary w-100" onclick="document.getElementById('changePictureModal').style.display='none'">Cancel</button>
            </div>
        </form>
    </div>
</div>

<script>
    function previewImage(input) {
        if(input.files && input.files[0]) {
            const reader = new FileReader();
            reader.onload = e => document.getElementById('previewImg').src = e.target.result;
            reader.readAsDataURL(input.files[0]);
        }
    }

    // Confirm before password change
    document.querySelector('#changePasswordModal form').addEventListener('submit', function(e) {
        e.preventDefault();
        if(confirm('Are you sure you want to change your password?')) {
            this.submit();
        }
    });

    // Confirm before profile picture change
    document.querySelector('#changePictureModal form').addEventListener('submit', function(e) {
        e.preventDefault();
        if(confirm('Are you sure you want to change your profile picture?')) {
            this.submit();
        }
    });

    // Show success/error popup after redirect
    window.addEventListener('DOMContentLoaded', function() {
        const urlParams = new URLSearchParams(window.location.search);
        const msg = urlParams.get('msg');
        if(msg && (msg.includes('Password') || msg.includes('Profile') || msg.includes('picture'))) {
            const isSuccess = msg.toLowerCase().includes('successfully');
            const icon = isSuccess ? '✅' : '❌';
            alert(icon + ' ' + msg);
        }
    });
</script>
