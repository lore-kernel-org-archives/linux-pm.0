Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798672820;
	b=xBCmV1qQ2CjlxSpkzC2e9StV3eOGDnYoxEZgVCLv3/Jt3uNrPcf9DIEx5WMC1M4SryLc
	 FJSKCZGJLaiFbWZZHbjnDxgqRtTGB56IQO4e4DKIpzq+m0a8kKb/JdFGg3YEnB3rAF14u
	 N3RMoGY1lXLn0QNx2J6oWKifNVdEzURX6YT3h2xTlPB0OLI7GPirGD6YeNTqek1SIPDZ+
	 dNjIOSUIy1p0AfK8TPA7ZMNV5zWtK2LaWTSt4ga8mRIMTagecELNpF+jE0EKz4faCVavw
	 IZYTtAKXymvDk214eoioZAzMSreNODxfGiw+6yTtDYYPdy6fnVstsCbuyhwsAENqK1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798672820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:From:To:
	 Date:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:Cc;
	bh=xzZBWL0sL1qJmv02criNZeQBExfJputKBuD92D8yVms=;
	b=z/M1dqlC4roq9LcU+eDKLKuJVc4knpKm6kL9YvYrYIj1ZMiPe5gk4PXzwBdLU3qnS6oL
	 3ALtIO+Md6BNZrMiqcED/iCQ5nGIvon2JEq98UIRLNXICB/d5DH3BGsQXQocikgfW+i6m
	 ZwLsrQFNEBNbR9T1QEcDf1YUsEgt3F3yp1gTz8SJEvYQA4VnI9bYK2Ym0mtxBjbRd471M
	 afowWAdY0Ov8umzvtD4Xf70A3hHaiNGxtoU74aUHBzWgGz0Zzj7lOONRZ1YpiGoR93GaR
	 OeT1PL1zO+aTODIHHQdbEx8WZD4Co9fZKKGbJK56rfN9z0hmwWLYSd8JWDwJGn2zT2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wTi+t1jk;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E377A606A31F
	for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 23:20:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E377A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wTi+t1jk
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so47649275e9.2
        for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 15:20:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798672818; x=1799277618; darn=vger.kernel.org;
        h=cc:subject:content-transfer-encoding:content-type:mime-version:date
         :to:from:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xzZBWL0sL1qJmv02criNZeQBExfJputKBuD92D8yVms=;
        b=wTi+t1jkJu20FZ3pkL6R9UCjTlbmSSFq8hSGHwoZLJSIacQmHkeiGzlS3VaE1PKnAv
         q+vYMObYkfooc5nFxgsRADj/BMNkZL+2eRpnN7C7vP0U4Yp3orHZN/HxWG/W8Hqp8/cn
         2iV9hZm8VowTKr+xRWws5hE7rHMwVeQRy6Ss43iWPkU1yHK/MbwzHxstZfFVIqpK+lzn
         fLucgpzi1xBVduLVMPxcVYzz53uvqvDoYsGiWx4EIPPtOnX7BLOE94okDi6M0QWS7AH7
         BpDLcwZHwobSLWXGSSiQWSiHQW5IIJTNYzDc3MG1degtOAeIURkD5J43OSE35a6FooZY
         j5Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798672818; x=1799277618;
        h=cc:subject:content-transfer-encoding:content-type:mime-version:date
         :to:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xzZBWL0sL1qJmv02criNZeQBExfJputKBuD92D8yVms=;
        b=J+/vHfRO7ZeY/ssBV79971U/41bno6JQY85Gk7/li/kDIF7OP5AFZlAz9d1goNCpWU
         IhKD8oFvN0uOpQq3X5TITb/nbGiLDPspcOxP/YaUlYgrQ9a3zXA2XZ1zk3eWiVJ6dVLH
         8wJuCTKChkIBxkIZKzkaB03zDvhKrkk7pM7XfVHDSGclxKs8WmSD7M3L7qxbyp2QCAN8
         2HQ7jHfrA5MbKip9E19uZ915RuAkY0ITN1MW3oVX19l5eO2ucJy3iupte2qSOpMy9ug7
         SppSMcpAyezEs05IJJhl74bZ6qUiasiKVvsm9hFnCrYZZiWMKnrsRxEzS5QOaYmmoX+2
         dq3w==
X-Gm-Message-State: AB4q+uFQYEnbE3K2/xgaXhD5uvERD/ACUn/pQtv95I4twx3Xh1tWw7YR
	GSsYbbCAy03i/hvW8EWO0hAoklCiepaDYpiSGdGNHpFjYNvkie+Mn5kyvx+LLg==
X-Gm-Gg: AZFdTZdb5orWEVqxndraQRFuyQDxLiLuoxRCeXkuRUy/YEULQSZxGl8mR7P3N42mHsE
	RfBSY9e0Rqm853wMITdylnnwmy6vw4NjV0IvJqbR1veAG0ilapVxBTPQzvwKZ66QmpCvFY6YMjV
	E9w9sceK2HbA12t3gO0U5thySxb8ngHR7J+Z+PagHXcoDBxIADdtsrtf3Ss4YMGwGZme3DVjBGV
	QGtf8QR2bNwvyqTUAKR2rWkHk2FxTxjNVw9T+HEg/8DQKItx7VyGGVxZGZUiBQ9ZF5k5ha0GPbn
	G/H6N6LYuJGtDPAIp+ZdK21tHlPbXFt1pg+GHA1iLfMut9xXy+S0/ksMdQ7WS4c7UiyyNvJ2uBz
	ZgmEm1sg5hMzVTXTPreXisAXS9URZbcv8T1euCX1tFThrx7LTyiN0y9n1PaU8jEHJp6fGRFiKEd
	CO7SBaWQm9aD1ZGqkMPSESENKOBE/eyrmgmnMnA5pv1E03UdPsQBoXAbadpVgstw8oh0s7W3Rwu
	DBjilsQchhES+8cLnEeyswdVrvprsttIXyUIe6N+aMt8KbgZ3iv2krVM61KVmrEW9WBdiP5clJu
	QBAdsEQYnknt28Q9GVPAUlgRxswV7+NeRH3U6JMb/F+4HeAR
X-Received: by 2002:a05:600c:8b17:b0:4bd:b6f7:7adb with SMTP id 5b1f17b1804b1-4bdcf8d9d75mr470967085e9.26.1798672818315;
        Wed, 30 Dec 2026 15:20:18 -0800 (PST)
Received: from letter ([2a02:2f09:3912:2d00:dec6:f0fc:757:72ea])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm838132585e9.15.2026.12.30.15.20.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 15:20:18 -0800 (PST)
Message-ID: <6b3591b2.c69518e2.328d78.0faa@mx.google.com>
From: Rio <caffeinelobby@gmail.com>
To: linux-pm@vger.kernel.org
Date: Thu, 31 Dec 2026 01:20:17 +0200
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Subject: [PATCH] cpufreq: intel_pstate: Reach the top P-state of chips without turbo
Cc: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, Len Brown <lenb@kernel.org>, linux-kernel@vger.kernel.org

An i3-4030U runs at 1800 MHz at most with intel_pstate, though its
ACPI _PSS table lists 1900 MHz (control 0x1300) as the highest state.

Its turbo activation ratio is one below the ratio of the TDP, because
asking for the latter means turbo on chips that have it. This one has no
turbo, but core_get_max_pstate() still takes the activation ratio for
its maximum. The driver then shows a turbo range of one step (turbo_pct
is 9), and doesn't allow it, as no_turbo is 1.

Use the ratio of the TDP if turbo is disabled, as on HWP platforms.

On the i3-4030U, cpuinfo_max_freq is now 1900000 instead of 1800000, and
each core runs at 1895.6 MHz under load instead of 1795.7 MHz.

Fixes: 6a35fc2d6c22 ("cpufreq: intel_pstate: get P1 from TAR when available")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Rio Abaco <caffeinelobby@gmail.com>
---
 drivers/cpufreq/intel_pstate.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/cpufreq/intel_pstate.c b/drivers/cpufreq/intel_pstate.c
index 05c0ba06e..ee75dd7db 100644
--- a/drivers/cpufreq/intel_pstate.c
+++ b/drivers/cpufreq/intel_pstate.c
@@ -2204,8 +2204,11 @@ static int core_get_max_pstate(int cpu)
 	if (tdp_ratio <= 0)
 		return max_pstate;
 
-	if (hwp_active) {
-		/* Turbo activation ratio is not used on HWP platforms */
+	if (hwp_active || turbo_is_disabled()) {
+		/*
+		 * Turbo activation ratio is not used on HWP platforms, and
+		 * where there is no turbo the ratio of the TDP is the top
+		 */
 		return tdp_ratio;
 	}
 
