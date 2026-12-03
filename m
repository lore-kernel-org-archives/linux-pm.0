Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327798;
	b=gHr545MAHK1NteF/H2X9aHYw4Nevdfu2YrZof4sb5HI/mylHhvyGSJl9ETB8hy4sWFiq
	 NWmfCd0zbiXcMqW6B4hsAHb2IP78bP5ytkb91MoixcLAr+RenHD1yMBSqrg1xyEnUgjPK
	 dqAGDAwcw/qb8FmkL6aGEghaDyE2zXWIJmoQY60LXiSNCBbdUm0ks2GG6nzUKDtDmWjd1
	 lNk4Efxq3pJIqswmXQZ7Il0uOwgVPuzc8TR377B1KCzwC76Z6/Zp36Bd4i8OJ66XiCJSY
	 /xxbNWUpRvS9/MrXsqN5bDOZCttkZG9qOT8HMtuRhu9+EW+A9D4G3fF+7dBuc266tbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327798;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DFPLUpcJud55vjLLpahQX1h2c3UyH4OyuPvfiRrhejA=;
	b=cFb6IzOknIKT0fgvMG/GqGNi1UGYrnWY1pH2Z7sWB/YyBJ+pvC6L1Li2/JleFFlB2eug
	 n5U842wpib9Bi5yUMyi/a17O/7slXjvqHCTLqPoqLcryeztJ3wRWiDtovCTRsZoawCVmG
	 nghi6CkrmxJIQAyFSvjTmpEV/hdbvHCoOJ5TzMAZ2z2q4DO4ebGWhBb9v8slW/Jr7FbaN
	 dtdPNor8bTq7YgMwe4tO5eL+ZPFohICQfzQppUalxQrjVjW7ivvj7lrwfn4LlmqtiuIfi
	 Al/YAIjpcphd5j8/E9NAEKlWe1zZD7bayDQhtMy3H5EBiATVuOwFuw+FUD6ydTjJ4Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i9LvU8XO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0B1C606A338;
	Thu,  3 Dec 2026 19:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i9LvU8XO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9CDC1F000C2;
	Thu,  3 Dec 2026 19:56:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796327797;
	bh=DFPLUpcJud55vjLLpahQX1h2c3UyH4OyuPvfiRrhejA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i9LvU8XOEMdPz0hhqL2rSsu8sBs6uqivmuBA575/mHzxFOEw853vhha/QuCOf3x09
	 gYKo7818SM12C04xnZQzlKlOPq+sB2qWNvFD2893lHvS2f3ykjYrj9ch7QSREoEqeJ
	 x9kDbmn0Dpnio7DkwqrcpQi8hOY5Ukp0qlcHSnLBUaEQqzS8xkv1NLcr0tUq0dob0V
	 NtkEnOWN8bubKDHXUmQrutBx538Y7Jlz/AMlR51aTs4dCIdD/6dZHBw508+4nvgvPA
	 5AxOifx5WlyHFwTNptN2MW6IDdmnkUYbLjxRLH3BMZ0R6717sA0ULx+FFTtNdQPAo3
	 kRjwjkZgLKXFw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Jacob Pan <jacob.jun.pan@linux.intel.com>,
	Neil Horman <nhorman@tuxdriver.com>,
	linux-pm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 08/10] tools/thermal/tmon: Open log file with O_NOFOLLOW before validating and truncating
Date: Thu,  3 Dec 2026 19:54:19 +0000
Message-ID: <20261203195529.3063246-9-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261203195529.3063246-1-lee@kernel.org>
References: <20261203195529.3063246-1-lee@kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

prepare_logging() opens /var/tmp/tmon.log with fopen(..., "w+") before
checking lstat() for symlinks or ownership.  Because tmon runs as root
and fopen("w+") follows symlinks and immediately truncates the target,
a local attacker can clobber arbitrary files via a symlink in /var/tmp.

Open the log file with open(..., O_RDWR | O_CREAT | O_NOFOLLOW |
O_CLOEXEC, 0600) without O_TRUNC, validate that the opened descriptor
refers to a regular file owned by the current user via fstat(), and
only then call ftruncate() and fdopen().

Fixes: 951fda3d8c64 ("tmon: Check log file for common secuirty issues")
Closes: https://sashiko.dev/#/bug/linux-d4578ca3-42ad-4e17-b59d-fc6d213bd412
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 tools/thermal/tmon/tmon.c | 36 ++++++++++++++++++++++++------------
 1 file changed, 24 insertions(+), 12 deletions(-)

diff --git a/tools/thermal/tmon/tmon.c b/tools/thermal/tmon/tmon.c
index 70a2ec50a461..701163b4a08a 100644
--- a/tools/thermal/tmon/tmon.c
+++ b/tools/thermal/tmon/tmon.c
@@ -8,6 +8,7 @@
  */
 
 #include <getopt.h>
+#include <fcntl.h>
 #include <unistd.h>
 #include <stdio.h>
 #include <stdlib.h>
@@ -130,37 +131,48 @@ static void start_syslog(void)
 
 static void prepare_logging(void)
 {
-	int i;
+	int i, fd;
 	struct stat logstat;
 
 	if (!logging)
 		return;
 	/* open local data log file */
-	tmon_log = fopen(TMON_LOG_FILE, "w+");
-	if (!tmon_log) {
+	fd = open(TMON_LOG_FILE, O_RDWR | O_CREAT | O_NOFOLLOW | O_CLOEXEC,
+		  0600);
+	if (fd < 0) {
 		syslog(LOG_ERR, "failed to open log file %s\n", TMON_LOG_FILE);
 		return;
 	}
 
-	if (lstat(TMON_LOG_FILE, &logstat) < 0) {
+	if (fstat(fd, &logstat) < 0) {
 		syslog(LOG_ERR, "Unable to stat log file %s\n", TMON_LOG_FILE);
-		fclose(tmon_log);
-		tmon_log = NULL;
+		close(fd);
 		return;
 	}
 
 	/* The log file must be a regular file owned by us */
-	if (S_ISLNK(logstat.st_mode)) {
-		syslog(LOG_ERR, "Log file is a symlink.  Will not log\n");
-		fclose(tmon_log);
-		tmon_log = NULL;
+	if (!S_ISREG(logstat.st_mode)) {
+		syslog(LOG_ERR, "Log file is not a regular file.  Will not log\n");
+		close(fd);
 		return;
 	}
 
 	if (logstat.st_uid != getuid()) {
 		syslog(LOG_ERR, "We don't own the log file.  Not logging\n");
-		fclose(tmon_log);
-		tmon_log = NULL;
+		close(fd);
+		return;
+	}
+
+	if (ftruncate(fd, 0) < 0) {
+		syslog(LOG_ERR, "Unable to truncate log file %s\n", TMON_LOG_FILE);
+		close(fd);
+		return;
+	}
+
+	tmon_log = fdopen(fd, "w+");
+	if (!tmon_log) {
+		syslog(LOG_ERR, "failed to open log file %s\n", TMON_LOG_FILE);
+		close(fd);
 		return;
 	}
 
-- 
2.56.1.911.g883d8bcb20-goog

