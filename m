Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326896;
	b=ksWEfo83uqE3bXW0zICl4AEj+GSbQrTLE6KgCKDQMgWqlwRW9mKVPAr/Rg70bhv7c6WM
	 BSqvm0pZ0TmY+Ln50lLUwinbBBQvpRvjz23i+gHMwNio3S7iUVVo4pHtfmg7ns+N1l9C+
	 yv5IQewEBWqY/1NqlBM+YCcR1OwffAlY/5FgvpqyqS8fp7FYcXQe6BhW/N2WiWtsX1ZLD
	 CD4Sw/6BQhrNZFglO0clz3/rzIxDLSUM1hinHD/XxfnQJAo7hYdq9rijUrwxV9B1z1jU+
	 ItZfyfkWdmJ9tK3mxK0OLgnva8yEmjLa1KflMinAemaTVaWehKvt6UOKdN1zCbskx/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j4Xdbi9mikevSbNiu6DOBXq9bBzfHGWXDjr1coGFFvk=;
	b=YvKxSH+siNaeNLc0MFKPWzt+uO52UM5YQzdYNhy3r3W1MLKse+Z0fli+Rmj0brsCZTeE
	 gamnv+r4/mCmS3JLHtGVYKY/588iacxe3SvNitBGK/hplR+KY9kMTfN46yvFVq96NqIby
	 z1hyifLdHANZ7mWW1kMu9xwzk17Ab996mj6h1uw7ahpjS1SRUHYaRlBiCnMVhcApeWmrQ
	 cTGuoUBPphL7b3346Q7sdL6vERhm9HUT7Jhi6Czn3oI8HvHhOTUGax6cPTEB0PzNOMa82
	 VDxXDhdH5VOFi+F6dZmSTyxjVA1ExvV3p6MkuI7aLYjQQQRiyTY9GmfLROV0BVjVscQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=dQH2iclJ;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D77F60A3826
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 19:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D77F60A3826
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=dQH2iclJ
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3874cf36e63so150158eec.0
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 11:41:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796326895; x=1796931695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j4Xdbi9mikevSbNiu6DOBXq9bBzfHGWXDjr1coGFFvk=;
        b=dQH2iclJM+cjMsB56GTfaMkfKPL+R7hcGM/hzTMcECCGnam9bzFD7mU96jiO+ZSK2n
         cvVz+ll3OcF9SghUFq+uyp77iXe05kgHN3uVFfhbYp/YZjLPXejOfo9PdCql+tSurxlf
         YztYOiP54LSMiInYDFK30OvjAq/oVNYU1N9+Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326895; x=1796931695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j4Xdbi9mikevSbNiu6DOBXq9bBzfHGWXDjr1coGFFvk=;
        b=0e0Ajt7H6uniLyJ961XFeAepuG5Roo46rg7A0RKT9mrXsn9R4I/sYZUU2Bb1yl0TN7
         UMGzTFm6cglaO99yG4KlemfnIcfbhmrWotX71FcaZZqcTFZ/aZbJpoxEeiBBLaMTL7/4
         mB0cznDs87z9WlLa5zP5Grwi6SPEPmZTYFTsFNEGkL8hJ/OKgKCqJrLqEk7RL0L7gDSo
         1vxdgTBOA2/UeMtIPqipD2Zu47XBSc2y/LhmdSKrwbjxGCh/H903L714V/qFS84P42go
         Oxo1/5KUryUI0OcwhtRWswfq+iGHGMuQjIqk7ApbDDV9iA+mz10P0rDlM8rEVu8oEu/s
         2IEw==
X-Gm-Message-State: APuU4Z90acoPmpfgOb4o/c2yOvdbqT19OLM4mY+TsDGPhLXNPWYhnxHp
	mcIZmKXpp4RkV5Mn7cUu9fExVB1zUEAf0wuKVDjEJdK2LxKo3+RUMwJwAcIEXw//3A==
X-Gm-Gg: AZFdTZcE496TXmphQSE3XZ7dUTYnc+NoKecqvriPOVnhRfv7Iytg1RgHqSp8LiXq7Ri
	MLhhtG+u3rW8ZFYJqT7Bxy1vXUHFFgK4crGdXLOublRQHWSLrY5Svaz+VAv6RTUAaVDOxJCtj/s
	Jc4EJ303960mtiMCzAtJzovFW/ddDlIT5AuxaaUcAmzt9L3N/Wp/QC2qgctytk2wTdv3Xpi2BMS
	U7lT6GasJ1y/qTzyhu8ZjdoWL6MdwMA0fUF//b2eGSHtNiXm6E8bMRT0kzxEaJ7obf+tOsM0xp7
	AMLuVJiE9lGDCpQ8B3kYvstQPLgl3vRpuoITT1UGg8OsyZWqTy1Ojtr+KZWf9frODXIXlscKtTn
	d2T1jn+WdvVHnUlymnL9ry9Ag1CmrUMS6uXmPv7uIsdAQr1Y3YAjs0vbGYWcl6KP2o2v8SlEYNl
	1RiR/GTmT4kDZCXgfP6BGiYOVL6QoW37E9FUI1Xh/rrymgKl3PJgTMuexJOmnzuzWZg1Q0Mve5u
	wzKOGzoKFVNkmvKcq/oe3JMZXndHW5YSfga1q8sODaLAmYnGrJl/IgQy/o1yxQS01dlo8xZYIsy
	sUY03QYYVx0H1sS6Qk+z+mSJZRn+xMyOTrNCI8z+v9d8RC66rm78h9/ZKcm0HBJ4Q4+m0GMAEjN
	j4Hp2aEni7Tan
X-Received: by 2002:a05:7300:d083:b0:380:f112:3cc9 with SMTP id 5a478bee46e88-3857093f06cmr41530806eec.38.1796326895196;
        Thu, 03 Dec 2026 11:41:35 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:4525:1fcf:d79:44a0])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-38707b612cbsm81202124eec.4.2026.12.03.11.41.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:41:34 -0800 (PST)
From: Brian Norris <briannorris@chromium.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: linux-pm@vger.kernel.org,
	driver-core@lists.linux.dev,
	Alan Stern <stern@rowland.harvard.edu>,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
	Brian Norris <briannorris@chromium.org>
Subject: [PATCH 1/5] PM: runtime: Drop excess last_busy update from docs
Date: Thu,  3 Dec 2026 11:41:02 -0800
Message-ID: <20261203114105.1.Ib8882402e2091df5a6c7206c844ab1d74cb594ae@changeid>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261203194116.2654103-1-briannorris@chromium.org>
References: <20261203194116.2654103-1-briannorris@chromium.org>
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

rpm_resume() already updates last_busy on all successful resumes, so
there's no point in a .runtime_resume() callback repeating it.

Signed-off-by: Brian Norris <briannorris@chromium.org>
---

 Documentation/power/runtime_pm.rst | 1 -
 1 file changed, 1 deletion(-)

diff --git a/Documentation/power/runtime_pm.rst b/Documentation/power/runtime_pm.rst
index ad700b63fecf..569456591071 100644
--- a/Documentation/power/runtime_pm.rst
+++ b/Documentation/power/runtime_pm.rst
@@ -704,7 +704,6 @@ Here is a schematic pseudo-code example:
 		lock(&foo->private_lock);
 		/* ... resume the device ... */
 		foo->is_suspended = 0;
-		pm_runtime_mark_last_busy(&foo->dev);
 		if (foo->num_pending_requests > 0)
 			foo_process_next_request(foo);
 		unlock(&foo->private_lock);
-- 
2.56.1.915.g69d5ec7298-goog

