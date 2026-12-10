Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918500;
	b=t/d5JqNzmwfIccr7epjD1Qqax8P/SDOE+lKwedyeCryE28ZVut1LFdUBmwWR3LzpeqBD
	 VY9QTqegnXjGlpZcJp7B4+8YXkptS/jsMPnBN0HLGFWgSC2NKCZ/WhX2FXurO4dEetqdk
	 itCb9aU+FOvoVZrCcggEQwgv6OtVEYmP9hSO7/YAEiwHsbqA+BmusTxKsJ2EYk/HA/sNa
	 PhZdMM8a2Fwk0aaIuscjYtUzjAURq8sjCKTnAnOkgJLgOwDKBqPF6mFIrJpbfn/EWNjde
	 GWFE4tJFeJ9K1m+KICB4FDvmS/ZdqR57DwG1kSor+ONvSL2n89fEKYBnN9ZQjs42YnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918500;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=T3kXJJ0uHFAbd1r3iwAt/gY0sdkMhixN5BS1ozTnRwM=;
	b=wel3SeI//4eWe0+V5MQgygZhi4v6kk2/8XTbDahf57pKlv6Rda84O9NtQ6DTpTn0AN2J
	 MPEJH3tP9mosN04ExOXEORBasGZ8e610l7q4e2y1ikJuf16UMJD1FaNnsfRMyPd4hdkNC
	 3CNpGOMb8nqVBIks+7kVM7+9kERITkPWf/3dUpH/wsj67XkYuR1CB8yLCwrureICUt7QU
	 1CPipVggjsESFh5yLT61M/PrZ4rvIur/qLQAHhA+flg3dgUK6kqrYKBjrq2mCelzKKkQd
	 sTuaPzXCvJW/Jhh6xGwrTN8fSO7d52IiFaiWSA0iblFR6OCnn/tZ9w3+dIxlA9AlVmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=JAmDC5go;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=1jQ2BpN4;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A70606A31A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A70606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=JAmDC5go;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=1jQ2BpN4
Date: Thu, 10 Dec 2026 16:01:35 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918497;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=T3kXJJ0uHFAbd1r3iwAt/gY0sdkMhixN5BS1ozTnRwM=;
	b=JAmDC5goOOHK2GMfnP0UOpI01aqjwPoVT61Br9VYp3wJW/Xuc2QY40oVDLjdTLantkbvBg
	4XzB/QjMfwDjTX6rhe0s1wIgjTXmAaL8xghyA4mlroYrwyoX3SC80Bpd5QeSOGUF7yfEuW
	QQAMKzBjOEit8kjR/NySmonfh/VkK9J4wC7A22aCeHK35BC4bnPLO1FeVzM8JzHY37Jvo4
	IkU8jKvN7RYwaJImK3TW4IdJibQPjVY5DTZZOw6y9Fx+wFjHvQPzi14Ac/YumctzS7zvvE
	LXwVXZQnZBG9E3oQheb+VfiGue538zD1tGCg/Q7hdlpr6C5nCTwnJTbw/TeHRA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918497;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=T3kXJJ0uHFAbd1r3iwAt/gY0sdkMhixN5BS1ozTnRwM=;
	b=1jQ2BpN4CIN35fay+pGe3gKD26u51Ov+OWnNJM8OxGOPgd+3OsdnbNAdBadhvcgKsIq/nG
	FkMYqYHT6ossxgDg==
From: "thermal-bot for Thorsten Blum" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal: intel: powerclamp: Use
 guard(mutex) to simplify the code
Cc: Thorsten Blum <blum@kernel.org>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261113223501.1581-3-blum@kernel.org>
References: <20261113223501.1581-3-blum@kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691849578.3153827.8021333723318734292.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     465ddbda7edb125e36d53ad45f30810fe219e78b
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//465ddbda7edb125e36d53ad45f30810fe219e78b
Author:        Thorsten Blum <blum@kernel.org>
AuthorDate:    Fri, 13 Nov 2026 23:34:59 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 17:57:28 +01:00

thermal: intel: powerclamp: Use guard(mutex) to simplify the code

Use guard(mutex) to replace explicit mutex_{lock,unlock}() calls.

Simplify the return paths and drop redundant ret initializations in
duration_set(), window_size_set(), and powerclamp_set_cur_state().

In cpumask_set(), use __free(free_cpumask_var) to remove all goto
statements.

Signed-off-by: Thorsten Blum <blum@kernel.org>
Link: https://patch.msgid.link/20261113223501.1581-3-blum@kernel.org
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/thermal/intel/intel_powerclamp.c | 89 ++++++++---------------
 1 file changed, 33 insertions(+), 56 deletions(-)

diff --git a/drivers/thermal/intel/intel_powerclamp.c b/drivers/thermal/intel=
/intel_powerclamp.c
index 67e69e7..7e4bea6 100644
--- a/drivers/thermal/intel/intel_powerclamp.c
+++ b/drivers/thermal/intel/intel_powerclamp.c
@@ -80,25 +80,22 @@ static unsigned int window_size;
=20
 static int duration_set(const char *arg, const struct kernel_param *kp)
 {
-	int ret =3D 0;
+	int ret;
 	unsigned long new_duration;
=20
 	ret =3D kstrtoul(arg, 10, &new_duration);
 	if (ret)
-		goto exit;
+		return ret;
 	if (new_duration > 25 || new_duration < 6) {
 		pr_err("Out of recommended range %lu, between 6-25ms\n",
 			new_duration);
-		ret =3D -EINVAL;
-		goto exit;
+		return -EINVAL;
 	}
=20
-	mutex_lock(&powerclamp_lock);
+	guard(mutex)(&powerclamp_lock);
 	duration =3D new_duration * 1000;
-	mutex_unlock(&powerclamp_lock);
-exit:
=20
-	return ret;
+	return 0;
 }
=20
 static int duration_get(char *buf, const struct kernel_param *kp)
@@ -146,31 +143,25 @@ static bool check_invalid(const struct cpumask *mask, u=
8 idle)
=20
 static int cpumask_set(const char *arg, const struct kernel_param *kp)
 {
-	cpumask_var_t new_mask;
+	cpumask_var_t new_mask __free(free_cpumask_var) =3D CPUMASK_VAR_NULL;
 	int ret;
=20
-	mutex_lock(&powerclamp_lock);
+	guard(mutex)(&powerclamp_lock);
=20
 	/* Can't set mask when cooling device is in use */
-	if (powerclamp_data.clamping) {
-		ret =3D -EAGAIN;
-		goto skip_cpumask_set;
-	}
+	if (powerclamp_data.clamping)
+		return -EAGAIN;
=20
-	if (!alloc_cpumask_var(&new_mask, GFP_KERNEL)) {
-		ret =3D -ENOMEM;
-		goto skip_cpumask_set;
-	}
+	if (!alloc_cpumask_var(&new_mask, GFP_KERNEL))
+		return -ENOMEM;
=20
 	ret =3D bitmap_parse(arg, strlen(arg), cpumask_bits(new_mask),
 			   nr_cpumask_bits);
 	if (ret)
-		goto free_cpumask_set;
+		return ret;
=20
-	if (cpumask_empty(new_mask) || check_invalid(new_mask, max_idle)) {
-		ret =3D -EINVAL;
-		goto free_cpumask_set;
-	}
+	if (cpumask_empty(new_mask) || check_invalid(new_mask, max_idle))
+		return -EINVAL;
=20
 	/*
 	 * When module parameters are passed from kernel command line
@@ -179,14 +170,7 @@ static int cpumask_set(const char *arg, const struct ker=
nel_param *kp)
 	 * cpumask can be allocated and copied before here. Also
 	 * in this case this cpumask is used as the default mask.
 	 */
-	ret =3D allocate_copy_idle_injection_mask(new_mask);
-
-free_cpumask_set:
-	free_cpumask_var(new_mask);
-skip_cpumask_set:
-	mutex_unlock(&powerclamp_lock);
-
-	return ret;
+	return allocate_copy_idle_injection_mask(new_mask);
 }
=20
 static int cpumask_get(char *buf, const struct kernel_param *kp)
@@ -264,25 +248,22 @@ static struct powerclamp_calibration_data cal_data[MAX_=
TARGET_RATIO];
=20
 static int window_size_set(const char *arg, const struct kernel_param *kp)
 {
-	int ret =3D 0;
+	int ret;
 	unsigned long new_window_size;
=20
 	ret =3D kstrtoul(arg, 10, &new_window_size);
 	if (ret)
-		goto exit_win;
+		return ret;
 	if (new_window_size > 10 || new_window_size < 2) {
 		pr_err("Out of recommended window size %lu, between 2-10\n",
 			new_window_size);
-		ret =3D -EINVAL;
-		goto exit_win;
+		return -EINVAL;
 	}
=20
 	window_size =3D new_window_size;
 	smp_mb();
=20
-exit_win:
-
-	return ret;
+	return 0;
 }
=20
 static const struct kernel_param_ops window_size_ops =3D {
@@ -507,10 +488,9 @@ static void poll_pkg_cstate(struct work_struct *dummy)
 	msr_last =3D msr_now;
 	tsc_last =3D tsc_now;
=20
-	mutex_lock(&powerclamp_lock);
+	guard(mutex)(&powerclamp_lock);
 	if (powerclamp_data.clamping)
 		schedule_delayed_work(&poll_pkg_cstate_work, HZ);
-	mutex_unlock(&powerclamp_lock);
 }
=20
 static struct idle_inject_device *ii_dev;
@@ -634,9 +614,8 @@ static int powerclamp_get_max_state(struct thermal_coolin=
g_device *cdev,
 static int powerclamp_get_cur_state(struct thermal_cooling_device *cdev,
 				 unsigned long *state)
 {
-	mutex_lock(&powerclamp_lock);
+	guard(mutex)(&powerclamp_lock);
 	*state =3D powerclamp_data.target_ratio;
-	mutex_unlock(&powerclamp_lock);
=20
 	return 0;
 }
@@ -644,15 +623,15 @@ static int powerclamp_get_cur_state(struct thermal_cool=
ing_device *cdev,
 static int powerclamp_set_cur_state(struct thermal_cooling_device *cdev,
 				 unsigned long new_target_ratio)
 {
-	int ret =3D 0;
+	int ret;
=20
-	mutex_lock(&powerclamp_lock);
+	guard(mutex)(&powerclamp_lock);
=20
 	new_target_ratio =3D clamp(new_target_ratio, 0UL,
 				(unsigned long) (max_idle - 1));
=20
 	if (powerclamp_data.target_ratio =3D=3D new_target_ratio)
-		goto exit_set;
+		return 0;
=20
 	if (!powerclamp_data.target_ratio && new_target_ratio > 0) {
 		pr_info("Start idle injection to reduce power\n");
@@ -660,23 +639,21 @@ static int powerclamp_set_cur_state(struct thermal_cool=
ing_device *cdev,
 		ret =3D start_power_clamp();
 		if (ret)
 			powerclamp_data.target_ratio =3D 0;
-		goto exit_set;
-	} else	if (powerclamp_data.target_ratio > 0 && new_target_ratio =3D=3D 0) {
+		return ret;
+	}
+
+	if (powerclamp_data.target_ratio > 0 && new_target_ratio =3D=3D 0) {
 		pr_info("Stop forced idle injection\n");
 		end_power_clamp();
 		powerclamp_data.target_ratio =3D 0;
-	} else	/* adjust currently running */ {
-		unsigned int runtime;
-
-		powerclamp_data.target_ratio =3D new_target_ratio;
-		runtime =3D get_run_time();
-		idle_inject_set_duration(ii_dev, runtime, duration);
+		return 0;
 	}
=20
-exit_set:
-	mutex_unlock(&powerclamp_lock);
+	/* adjust currently running */
+	powerclamp_data.target_ratio =3D new_target_ratio;
+	idle_inject_set_duration(ii_dev, get_run_time(), duration);
=20
-	return ret;
+	return 0;
 }
=20
 /* bind to generic thermal layer as cooling device*/
