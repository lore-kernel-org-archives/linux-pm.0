Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796110195;
	b=lt4PSjIKFWnKlfNZW5gY05PPM+JrijY0S52+SiOL1tALbgQxzRUnGj0hD8kWuoyruODX
	 TOzL/b7Q8xCqLnVvxJ3lt0wisoNF4E/OHLMV49dF/z9we/kCrW6Ly7muDZU5yNTW3PEgL
	 Dods1/J77YFlqLqhjk3qQ/cThlpsjaDSRcTupuhliet+iizYSnZL11kqZBGj16oY463ZF
	 rhhoS/cOeT+ZXYr5up+phpuypfHAIXiYW0XM6CGY3lf01phSjiQt36VDsxgHbq30E6QIB
	 z6Ss9itvfPWaa9McnFkkIKTfLzflave8kMroxMyc/E6QgWGyvk5GABySP7uTZfVa7PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2kckUWA1mwNK0q6ktC+1BzSfly+AgF5c2jnOKJ1DRds=;
	b=cHXk15qIVHCQx3A2WlvYOQ8xTSgSxWuFBggxvqznLBAN3GcM5HEJsLj+qMIlHS78Y6vH
	 G8ifGwX39aEfUqaaOgIvQafc2TJuT9O7myN4hvKZzgSXgj1LyqsHzSLrxT0PCRN90yyTS
	 tPeLOqFF9WpWzo/hm2uknJtW3lVqpfnAgk0bNZW6VHMWUJyzx4BZj3NwAk2pqVXTPT0Vw
	 vCN7O56PYKukI+CRJeztUQOCbH+mqPedbQ44y1/RMSMlIYoqGidGb19ma/re8TCSAIoNJ
	 g5Fym8DKMsTpUHZ/rYhrb7o6fpMpEp0v/U5GFCSXMEE8ziZtXvwsqnelAFccz55g6Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i7jm8H6f;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96EE6606A68F
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 07:29:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96EE6606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i7jm8H6f
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cdec7d572bdso305012a12.0
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 23:29:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796110194; x=1796714994; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2kckUWA1mwNK0q6ktC+1BzSfly+AgF5c2jnOKJ1DRds=;
        b=i7jm8H6f/ooPtZTj1dyIl3WStFO2pFUOMAq+lsqkK6cA5aAzBU+b9LpITQD8pAigw2
         ILnmuNl2+wAsDNmCVnsZ8AO1yYrHy1oyoY8UYonQh6S1U49XEL5Y6ZXwg48wwQDXRNo6
         v6KzWX/wPisorXImqar5Nr5uWdxYTr3dnNPWsBAvmvpX+G1SifRmA2Ncg8W4F9hdx4Ia
         C6k8pS0zIjDWYODRWO726vT6syR0QFctLco1JNE+rbmyftPZYNphSdPPDiUkjj9sM7S1
         1lAbYXHIvdX/dgQMeArHh5GmUiGAAtF/NZMddbJw3zGh+ZVimUyfyqJ+4aaEYnOlb0tC
         b4jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796110194; x=1796714994;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2kckUWA1mwNK0q6ktC+1BzSfly+AgF5c2jnOKJ1DRds=;
        b=QmkMPmweGkcO87QyAiefy9UqrkRnHr8sPkkNRi44fGI21n2Y8TStFf2vKRniBzOY9u
         kt1pLc0y0p5M7foO1OteyPWLx3dW2fGz03ryafCOhyF/Kp+MgS8CB5UTrXjZIROUyO3V
         4TfbiWpS3SxoISAaHiv8nQScQywaFwU9D4X1FdyJSZNlqZfoOqGcm0ozWbYRl+us5uVA
         pia8wZFTKgaD5i+MuOnkcB1+/oZrwpnMORbyXGnDPnprLl2VeqT6HBlIAf0fFOP6OGJd
         4IDTQJU309rloG1kneKLwMnhEC/uKYjyw5O2A5pYr+4nfjnhodD3IpVBx8aYElK/x+RO
         w+NA==
X-Forwarded-Encrypted: i=1; AL+hErE963DfvhIxHx0uNhKaD2vuATy/W6vv+Q1um1n1pTSlV7vw0za/JQiU2i4XY1riCDIZDfE28m483g==@vger.kernel.org
X-Gm-Message-State: APuU4Z862SbVvlvAyyJA8AxkEy+MbNJ/wGzXXLH1NFIUKCXhv16igp/R
	BiTcpBh4KXGV/IVpe2OxqoadvbxtDXZEzxV4jc4E9NtJ+KxYojf51oTK
X-Gm-Gg: AZFdTZdYy0utCJL16V+H0StA6CaLdBKx4JeEk4dw4E634eNfhExVnf+GiX5lpq+oqHz
	MELXhve++2okOAmVHO4vWgLYzRi1BQ1EH0LOO3+KJ6xSTpJbvNG87WhDZ9YHByfYOGQWEFfIzJE
	nzxoZQnMWSkkM4GMtX80my1DAD2SMSeoVmG09kzBthYMBxDlFJMiRXN/IhZ6IlRctVglpzBRpyq
	0XZm4yypGdlLpmbvLxyb4jACWcH9xLRsVBuxPYHF/+SGFKwMq+y2Loc9uqhtrsj//Ekg6tS/YaK
	JIxxpyIGG+CgmphHTQBQ3a9yJ/6cnvzRoaqsqJ0auZvkicKHyolG7xtEfZ3ayVF5ieA6PCpJEMz
	AQDmGCVt1kjENaH7LuZk1/BHXXHiImUtFpY/n4Bo96w0k3muk/RXmi0zQ4BHPgVdbtv5Z5d7rIh
	5NG/sKgsPSxFRMqchwEmbcvg9P8zpULKZVxoQvd86a2oXQJVNcrx5uYgKnVDZrg9Rb683fZpunC
	FHqHuilR28MBAJM6KRaKCsKvmEZ00mxxLtTlZWef4Kl81785Rio3RznlT48XoGhPYnVHKbeguSQ
	Y6fXavv4SXF1fG5eEZJKjr6otTeaD+RiNoakeVCCu9mk
X-Received: by 2002:a05:6a20:cd58:b0:3fc:7f4f:ba46 with SMTP id adf61e73a8af0-4014ae7675fmr38906692637.2.1796110193810;
        Mon, 30 Nov 2026 23:29:53 -0800 (PST)
Received: from gmail.com ([1.202.120.172])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cbe173453dsm15947291b3a.25.2026.11.30.23.29.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 23:29:53 -0800 (PST)
From: Ziyu Zhang <ziyuzhang201@gmail.com>
To: rafael@kernel.org
Cc: pavel@ucw.cz,
	lenb@kernel.org,
	gregkh@linuxfoundation.org,
	dakr@kernel.org,
	johan@kernel.org,
	linux-pm@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] PM: core: Do not wait for a device's own completion
Date: Tue,  1 Dec 2026 15:29:44 +0800
Message-Id: <20261201072944.73205-1-ziyuzhang201@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

device_pm_wait_for_dev() waits on the completion of @dev when the
subordinate has async suspend enabled.  That completion is signaled only
after the PM callback of @dev returns, and dpm_resume() reinitializes it
when the phase starts, so passing the same device twice waits for a
callback that is still running:

  resume of D                      device_pm_wait_for_dev(D, D)
  ----------                       -----------------------------
  device_resume(D)
    device_lock(D)
    resume callback
                                     dpm_wait(D, async = true)
                                       wait_for_completion(
                                         &D->power.completion)
    /* returns only here */
    device_unlock(D)
    complete_all(&D->power.completion)

The wait has no timeout and device_resume() holds D->mutex across the
callback, so the resume never finishes and D stays locked for the rest
of the transition.

ehci_platform is the only caller in the tree that can build this pair.
ehci_platform_resume() takes the companion of its controller from the
device tree and passes it to device_pm_wait_for_dev() together with the
controller.  A "companion" phandle that points back at its own node
makes both arguments the same device: of_parse_phandle() returns the
node and of_find_device_by_node() returns the platform device that is
being resumed.

Return without waiting when both arguments are the same device.  A
device cannot depend on a completion that is signaled only after the
callback it is running returns, so there is nothing to wait for.  The
other two callers, in usb/core, always pass two different devices.

If two EHCI controllers name each other as companions, their resume
callbacks can still wait for each other's completion because the device
pointers differ.  One option for ehci-platform would be to skip the
wait when the companion is another EHCI controller that points back to
the first.  This would preserve the existing resume ordering between
EHCI and OHCI companions.

Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>
---
 drivers/base/power/main.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/base/power/main.c b/drivers/base/power/main.c
index 88a31e09e4f3..16506c1fac8b 100644
--- a/drivers/base/power/main.c
+++ b/drivers/base/power/main.c
@@ -2401,9 +2401,15 @@ EXPORT_SYMBOL_GPL(__suspend_report_result);
  * device_pm_wait_for_dev - Wait for suspend/resume of a device to complete.
  * @subordinate: Device that needs to wait for @dev.
  * @dev: Device to wait for.
+ *
+ * A device that resolves to itself is not waited for: its completion is
+ * only signaled after the PM callback that is running right now returns.
  */
 int device_pm_wait_for_dev(struct device *subordinate, struct device *dev)
 {
+	if (subordinate == dev)
+		return async_error;
+
 	dpm_wait(dev, subordinate->power.async_suspend);
 	return async_error;
 }
-- 
2.34.1

