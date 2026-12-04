Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796356072;
	b=1XNLlA9mRZfzq6Tz9YsdhVZ+1kBNlNwBnrc0x4NcFx8EInXnp1yBuLUXrXxEoMIKRU23
	 YcuZ0DuMS/Z8ESdMHhEhcJDEHVK0pcdr4Ht3fYdDJVT1KW0hor86yg9g0Um7AlqVe7e6Y
	 d3uW/iH2/kgqdXCOzA2i21woN9MRSbXksvA2VoLk6wiOaZvnAHlinxHFCYm/+mK10Idou
	 e/ylVG3ZCvlSy/ivncca6Oj8FzRYck9H2l86Rcar+QVbJESzb3HwmotAy3Bf5twl91pbE
	 Y5JTaxt+gN10zDJQdDWzwwFuZV8GpM18mPgkP1dbftoO4GD9y04akJdv6vS7lJTQoMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Fttxto5gHFtIkDWVXjYOqk6V832WzjPS3c8R7kiGOIo=;
	b=La2TF1J9FyT25KQjw2KswVIfLf6RbULbBg9PchIJ4xF/QDkDCanAt3h0PP3IGeYnB4H6
	 HJVZ0J0+jIsNhBNmJYUUDEWsbPudJtWY1eZ4RwXSBS0Ew2rBICGzIY80fmT0a68BxMOyN
	 /Ynaz4sMIZ48QA5rSIkFZUt/ne+c1zrz7CoHW9En63AvPncqmjO8tkXMlimyGLgAj3Z/F
	 Nv/7VwzFRF2TpVmYGEXx57D4jLx8Oatqow1T5AWfXRv8U2gJi2bKLQdtfoFMo9yex1Ymv
	 vxO/rvh/SGv545ZiV/eZ99+hT7kSWyhe6ShBSsP5OeFC2EP1wkc+2ck68RdJ2NuiAuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PhKDXRgJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910A2606A322
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 03:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 910A2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PhKDXRgJ
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-97ca72f2cd9so224371241.2
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 19:47:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796356070; cv=none;
        d=google.com; s=arc-20260327;
        b=LFfTnJg5N8PgySB5ulnCULFcvwtOjBBJ77LIj44GeJQRcOgTRHhFP+wVFUFJQlczSj
         NMroBvaZ06PriEUdD6+kjAt/uW+u2O9FIKG3sndO6DuSjzGrkXqGQHw/neLDEI2Wm7DE
         J2BKbtjYebedWfNJbMxaBTstgqcinBA7y33Pt5t27b7KB8aDf7D0DzPoQBNOzur3NEyn
         kiKwHiXgn5nKnqB3GNqBdN5l2tC4mx8UZoW5bOLS19DlfuOyidZJylrNs6JenMZNUIUB
         SMucQ4z+Ad+TWtLzsCEIHHI8oTnNOHdTPmPWbnD4wtdx7Iiv3ro7HOcgfgxnaWcEnnfb
         H2nA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=Fttxto5gHFtIkDWVXjYOqk6V832WzjPS3c8R7kiGOIo=;
        fh=nZi31EF5mF+xaeM9E4KwUXVmpG3sFqhTDb0dWMWhaZE=;
        b=bvw8cYZVxDSSEbD/X82qHjNq7OJQ455ydSqvv3dc+Uek8CoST0sg6l8t/j1u4MUGcB
         hXHgWvrLTMX0xq0Lo4dkR8Yxg9pvC4/TJ6B8VvWP9y6VGw97eUpAlxKD/Q52b3UiE0K5
         LTzknGcqFn3633eD+FbXPH0WYWj+5mZmkJJqoDUTJLLN0qOq1mefbHY8s7ftONczwDUX
         OBlpPY7wVOj3Dnhpf+lpdE0LRhjhr1wAE6d62pzrFmQiLpR9e3GFNKcSxZ9cGxG7AmNE
         1NPJm0LepwA4vDuSA7/C5qYQ0NgZxig+88Wffzw2ZQppgSSfjDRza0SRfbTQ6o/PLUA9
         OeBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796356070; x=1796960870; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fttxto5gHFtIkDWVXjYOqk6V832WzjPS3c8R7kiGOIo=;
        b=PhKDXRgJleGqZ1+gGCpQ7JoxaGWs+XgTMlnFtB3ng4RwXuNEm3f8Swi4QYhJatbNqm
         Ko5wOAZvxC4jxN26byeMXfZF7tHQgJZhipP8UVCuEp1k0GDcH3SPbv3a2G2BKNw/uUX2
         GaTj+CRJUGAgS7a5Wr3DNV2Ert4K+hw73Ow/iQsv23Bz3GVzVom6CsS7h0HlrUaiJ82Z
         CJbuX8CEU77ufTzV++za1Wa3jUcNPgJVYXznf+CTA7OtyQmwfm4ybdTD2eVuLl5cGqp+
         DLhBjgQ5S1HRpkCqkNa2qCN74mCDu6nHwfP7t3DTysCKbhKTT2q2c3M5LbAv87zp5XDo
         f2fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796356070; x=1796960870;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Fttxto5gHFtIkDWVXjYOqk6V832WzjPS3c8R7kiGOIo=;
        b=ok83+c30WVD54lWVH0hN5sUViWZMMom+9ztJw9RVAA/jmcD91dvCHStHRWQIFA6i5r
         CNVJbDKYBJLEV0T4LYaJCrB8eetXoiEieiifHZaaJTYC2BsXyYq7fFGaU7utLXqnrJK0
         +R9RQzARPdo2V405NIkluncGznzrCXXpH9XSyuQZyqNuh6uO0xmgFYV4Rl1S+fRQDdQv
         CvM9613VxZnLlvl3c8ebpRF/z31NAELeUTIufHOYPZLsUJh4WxAqSWEBwT/cyu9gYS/U
         kDcGgHvdDo48xB5VaGBHwxD1d59Rwp1V6C34usQnizc51V8bqAgAzk8bXEh0b8mOT7aV
         jJGg==
X-Gm-Message-State: APuU4Z/4WlGvquDmoAzb7PQ9hpzY9vwjSWwRdambFW69T0a3jeyX8Br9
	xGWLth/Ps0jGNO0StMyDm2y9IhulfNdW00es6F8n3tzCtjAuXY1nn2fewo5BaXv7AtqSRq/+w58
	7iHIWKqO4dUjLT/rJFuwl4R2JsFb8OD1dEowtQlo=
X-Gm-Gg: AZFdTZf0t9SDIS1DjsPDSybiFHBILzmkPXezW7qGue5qQPN4DcCmt8rL8eGVjEVuftf
	tQhuMUBD8gop23vSYhA8tq7EDwcfB2sDm32lAVQeNosHFBGv+jFYfOSOWx4LRbnjTYO2nyzAZ4H
	88OCXHJTOj8EgzDF6Sd+CUvtkD7i31flANwUemLQZsK04s3SQBA0e1ai0K3DpMJxiBzxQjXybTN
	FHIztxKqW81RTq7HL9pyuUtX5uEPqUoCyvTsM0/PFgSiCEaTNDoYT0hFGpcS3hWX1PgRYtt8Y6v
	iICiwX76R1lleJ1hseJa5ZcPMro3HVyEO5Bt1QSA5P9TZTGqW/5tW5YddrKUSY5hPwj8nps+BG7
	f/TsOEaeLCDizUIKbX8JkdQGOiJ7iwLZQgV3Lbw==
X-Received: by 2002:a05:6102:5122:b0:7d6:83ea:1183 with SMTP id
 ada2fe7eead31-7daec7db9d2mr533622137.23.1796356070577; Thu, 03 Dec 2026
 19:47:50 -0800 (PST)
Received: from 292824132082 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 22:47:50 -0500
From: Anggara Putra <anggaraputra87.ap@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 22:47:50 -0500
X-Gm-Features: Aa3M54qLzsgbK0xPen4ReFvUqcL-eU5INgEW7ZSN6FGolE3_x6UZYWcWe38Lg6k
Message-ID: <CALo22m3zGuEk3++3g4JNrvH8OcGB0C+j1PLBmKPgqEM4TsnVhA@mail.gmail.com>
Subject: [PATCH v2] cpufreq: Allow a terminator after a full-length driver name
To: linux-pm@vger.kernel.org
Cc: rafael@kernel.org, viresh.kumar@linaro.org, 
	linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

"kirkwood-cpufreq" fills all 16 bytes of the driver name. The
scaling_driver attribute formats it with %s, and its 17-byte
output limit leaves room for only 16 characters and the NUL.

Reserve a byte for the driver's name terminator and use sysfs_emit()
to fit the complete name and newline. Governor names keep their
existing size.

OpenAI Codex assisted with the patch, commit message, and local tests
using the public KSPP compiler diagnostics.

Fixes: 2a4bd9f0db24 ("cpufreq: kirkwood: Add a cpufreq driver for
Marvell Kirkwood SoCs")
Link: https://github.com/KSPP/linux/issues/374
Signed-off-by: Anggara Putra <anggaraputra87.ap@gmail.com>
---
v2: Restore the tabs and context spaces lost in the first posting.

The Kirkwood driver and CPUfreq core built for ARM. In the rebuilt
driver object, the 17-byte name field contains "kirkwood-cpufreq"
followed by its terminating NUL.
The scaling_driver attribute was not read on Kirkwood hardware.

 drivers/cpufreq/cpufreq.c | 2 +-
 include/linux/cpufreq.h   | 4 +---
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index 4332cb1..a6885e1 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -841,7 +841,7 @@
  */
 static ssize_t show_scaling_driver(struct cpufreq_policy *policy, char *buf)
 {
-	return scnprintf(buf, CPUFREQ_NAME_PLEN, "%s\n", cpufreq_driver->name);
+	return sysfs_emit(buf, "%s\n", cpufreq_driver->name);
 }

 /*
diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
index be1eaa4..0f6c0f5 100644
--- a/include/linux/cpufreq.h
+++ b/include/linux/cpufreq.h
@@ -31,8 +31,6 @@
 #define CPUFREQ_DEFAULT_TRANSITION_LATENCY_NS	NSEC_PER_MSEC

 #define CPUFREQ_NAME_LEN		16
-/* Print length for names. Extra 1 space for accommodating '\n' in prints */
-#define CPUFREQ_NAME_PLEN		(CPUFREQ_NAME_LEN + 1)

 struct cpufreq_governor;

@@ -353,7 +351,7 @@ __ATTR(_name, 0644, show_##_name, store_##_name)


 struct cpufreq_driver {
-	char		name[CPUFREQ_NAME_LEN];
+	char		name[CPUFREQ_NAME_LEN + 1];
 	u16		flags;
 	void		*driver_data;
