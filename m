Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663952;
	b=tVH0/Ub+VIkNt4CXnJDpBcSgWSaU9FONk3NYDYhTo9UzXbLan9OZNAJyt858RaF+hh99
	 NRlV22wfGqKvkslQzOMhErJz6ZomlEYbvuS1Kdrw9RCYAhrHZRmLNdDYkU/55dVvPnKKx
	 AzQCIpSU2jpTkKeZICrM1iIrdBXzP5YS1IBKJPWdeBom3SVLHV7mm1/IVrOvGAMVUpZZD
	 3Ktv9BcoKybN8+l/GtwR2mf9ASCBFfCjLmwTDyJS/s2Hfo9vKgrpa0J81kC+fP2lPg6Ds
	 8yBb/Gt+JwXRc3/e2R3iNvQCoHwqm85T9a5fNwXwCwzs5UKr8HxsHFGNKhwHkB1fRNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/BKa7G9U7NBH8EYTzpeLXRm+fZiwMEIkUquNNd0e7oU=;
	b=Kz4Pd7Zk1prR1EUnj22Ts/y5xdkrjcBX+jacgr2Q8rWsmVGtptFdgG4m8VUVIQLPqJBB
	 z8nMah+DA0F/d2YJyoLn/s+SITGQ990jC+5OnB1R/yVgXslMX6TL0aAolIoQjFaXPqoOS
	 C8PRI/+G+SC7EGMXmC3i8TQ5HTY3RBDvrY+77kAchr30T+AYW6R/LlyRW+k3KL8fQbZxG
	 Sh7wQSjKVgl0UGnuUwFB06ANL60j+gZ+AuwtB4tECm4anlwwBVrArKgU8f+Q6wXFIOMkF
	 2IGkfKzaknwZ/Q7FAUX5lwFaEKM8hnJHrUeMfXm55ZzH0oju6GJrYnFv8GOQgiF6Erw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KN1p6B25;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08E77606A683
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 17:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08E77606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KN1p6B25
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so1641775b3a.3
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 09:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663951; x=1797268751; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/BKa7G9U7NBH8EYTzpeLXRm+fZiwMEIkUquNNd0e7oU=;
        b=KN1p6B25U1ixnEMssyaW5hX5FD5wl8wmVZsJWJxNCEGYmmZT8+zJjiYGvjYU+d+FtE
         zxL3bPplBHyD7tW0k9CcPe/ldLETvhklJl++FYsLS0QHIS7046tRXsuUHbHS7Rop+aow
         lUTlFBeGk8F/NEhgW6irMc0HZhxFaX8w07hq8FBgAjq/ReOdtgtkf1lvUfgI8spVgh1a
         BmPwWAXsxwW7nGy60nHOZpZKmSRemkc5aT6k+tE1dmojPiOpK87DNuWS59H2Uin8RHsb
         lmiSW+NkP/8REtlo14/ALsHhrKeG/JqeAzxMINVd4Te0xrLm2YG6cMlE5pDwmWv/1+fY
         lF/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663951; x=1797268751;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/BKa7G9U7NBH8EYTzpeLXRm+fZiwMEIkUquNNd0e7oU=;
        b=XrfLSt+QfyZMvR765tbTR5t0MId0VT/h7AW1HpgLLWyC+7cPprjh0/99M8wuQmLTGI
         P8wbi9THGYlJzTL0nwqo7zDDeUFNSQ0qVDONYZHz3RhFJKgmzxWw0+hMFV1bcR5rYkuw
         P27zdkdzC6kXAa9ROVXMNMi2Fpb+HkBcVrx+p9p8D6z5nodhdLMi+8RMAgqM5ikjH7sd
         GLIFnzwn6Vr2Ayr2TQho6v587m/2UiOOpEidSLUyGvDfuqnR/RyunCXhp9JSo7Jnvejd
         gjKXYEbhxB659Q2ODyX+a8T2ClCwv+4R18P56/Zy2UklyGmxsZvw1Dt+Z8vAk+RSScWw
         qa5g==
X-Gm-Message-State: APuU4Z+vlu7qDiYLDdbf71RA7EjmG7BrLcLgTHl/O69csB7uYraYYt44
	rYU3wM3FbRPftFRPddbZvkUvvoi+HNuxkI+Bh5BkcWY32+lPXdqD3MEz
X-Gm-Gg: AZFdTZexI5jVRodIWJLYl4mtamYxrBGUqQttE+KfVzF+4zTCV8LSXWNJUx92jOOj0Pt
	yVHFFiF10WHGy99uY8KRjGV71klqkZ0RjX1waeoIQ0Ge2pYM4sk+pIrIzTDMkbKUAYDjVHKW2Lx
	7xWPjLajQIaoWXkUX3Q1SA7uFZW4+5WFenYBrwxYMR4XDkaUa7PcITEpE7o0cRAqliWds+TEEEr
	54eAJloZhhLpgthmMdx0DCcOLzrRhb+BhKIX9/7RPmKOP5Umx9v3tb4eqBAvFc9z+VqWKfAgxpj
	+pR6vJOj/Gr+WmEzEnbR7mygKj2cWDJFSz26rm//azs9AtagYTfsSMRSaZntk96FD7V6Hvk1CGp
	HV9HWPfpqaaesTbwDxY8asZye303x8cx2rDeH7xDBSuHLmzguIp93vlN9FcoqGeDtbIvaJhd0wK
	2RMcoNRrnYQxwm2Px+z3creX2eG6B1jz5eTBWSJG4O3hvZogcRd2SdRvYLD8ultQo6/WhqVs5pl
	26RTUlsYkxcWnMTnMubfpsOqlj1Uhs1mTzNTLv0dL6jVvggow3jjPfrLJTRHIRm0GPucV3iWmg9
	GHs9B7cZ5GkDXHK8ap0BD67HMzzmkePJiuXQeqd7UkHeTvsQHqOG/zzOEpFqo+0MIlL0RVCl+Sr
	q4KKQ5vJmNePb9JukajagqENWuTmsOO9aueGRoLdDIkb277Y/DOtWHZTtp8IuTz0c
X-Received: by 2002:a05:6a00:189b:b0:8b5:c1f1:e94a with SMTP id d2e1a72fcca58-8de2e3dc402mr8909182b3a.48.1796663951207;
        Mon, 07 Dec 2026 09:19:11 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-592e-19d3-d0b1-8e30-d4e5.dynamic-ip6.hinet.net. [2001:b011:2005:592e:19d3:d0b1:8e30:d4e5])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e03a36398esm3382231b3a.40.2026.12.07.09.19.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:19:10 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Sandy Huang <hjc@rock-chips.com>,
	=?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Damon Ding <damon.ding@rock-chips.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: linux-pm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] drm/rockchip: cdn-dp: Fix runtime PM usage counter leak
Date: Tue,  8 Dec 2026 01:18:25 +0800
Message-Id: <20261207171826.59058-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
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

pm_runtime_get_sync() increments the usage counter even when it fails,
and the error path here does not drop it. Use pm_runtime_resume_and_get()
instead, which leaves the counter unchanged on failure.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
Found with a Coccinelle script that checks runtime PM get/put balance on
error paths. The patch was prepared with the help of an AI coding
assistant (Claude).

 drivers/gpu/drm/rockchip/cdn-dp-core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/rockchip/cdn-dp-core.c b/drivers/gpu/drm/rockchip/cdn-dp-core.c
index 335177aacdef8..6fbd2fca16533 100644
--- a/drivers/gpu/drm/rockchip/cdn-dp-core.c
+++ b/drivers/gpu/drm/rockchip/cdn-dp-core.c
@@ -107,7 +107,7 @@ static int cdn_dp_clk_enable(struct cdn_dp_device *dp)
 		goto err_core_clk;
 	}
 
-	ret = pm_runtime_get_sync(dp->dev);
+	ret = pm_runtime_resume_and_get(dp->dev);
 	if (ret < 0) {
 		DRM_DEV_ERROR(dp->dev, "cannot get pm runtime %d\n", ret);
 		goto err_pm_runtime_get;
-- 
2.34.1

