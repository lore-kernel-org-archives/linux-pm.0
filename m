Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577104;
	b=dq7JBAGuetJvjqLeM/RW5J8tWO3QAbMgor1DIVBUzEtUhTy7dsL7o7X+k7BC0SU5zBB3
	 cdLnCFd3FyWUnsUZNZvzKI4sm7ppz8nxcWnnnP+aiydQLTk8DMkcoBbrrANYKQLaRSEtf
	 1ost54aWOk3BdB6VJCmt2lfRRSNjCs5f23e4a8iphhv1wzKTX2BQ/zyMSq7wc7S8BJHYX
	 bKVXkNCITniFyj8thwU9GL1afJ/2PMglbBZ36lQ2swkMUFW7G+wwc/h5p0v4/Z+COiRgP
	 bxtJ+ZH+wgzWHY7E7AkBQNbBoA6tOXyQGm+BbH4ryggxt39P7mHyJQJj00dZxfpGhCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=I4C3qovei06j5Nw00bLaM5I0my2LNfcE1b91eLFb5fs=;
	b=esZr2bPBt6TU3lw7rFT5pYxai+v+M0C/Pcb3dzZoKOrjAO5PQc9AUE6O8JSw28OFs2Ss
	 va6gHhQwJRjS7ZUYG9lW556d4khei4w8SOqFAElrH9S2VFOLpRWKti0f1WkQ3cHKzMMt+
	 Drt83cElGWdSBCf/nWGFNTHosVgfFllwrEKlfYG/Vz87ye1v1RvVBXDz80shNLVaYXBE4
	 Po1uQ81hN0Mo0jh34asmFYPwEMdRweDmpk7ifewODz3PTBpvytNed2tEPOQQfKGIgqAuF
	 3noJMiCnpQO2/AprNOarFpLB+T3pGLqNqudk016CRe8lpfpT4b92ekshms79iy83A7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=asU1ksDN;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA8CC606A682
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 20:45:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA8CC606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=asU1ksDN
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso54628565e9.0
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 12:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798577102; x=1799181902; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I4C3qovei06j5Nw00bLaM5I0my2LNfcE1b91eLFb5fs=;
        b=asU1ksDNkv3e+NTDDhKYEtpEK4hEiBVBqMu6teNxVcfwabdMFgVDI8RP5QiIWBk6yk
         ufP40GvAWpu85fbw/eE1bQJ04NafmoL+kVv/mQLQZhzrZxrEy23jjA8IgZEGMiGb0eFT
         0tl4UHcGMkz8CsrwVP/SKah4ccVe8yU6sqCOMWOYtO6VIjJVe++DsAF4nxQKKn4c3drE
         eWUzEwkkMeKhU2gZKrZzuzjDna8xiuCx+f+psFKORsBweoDqKtBl7kepB2XU7G8Br+Ew
         Szz4YTTS0+5SLFXZ+RSS9tcZ0dR2SGsZqmYLXLQyBld7kES8+qeoPWPI43+TSm8/gwjQ
         7sLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798577102; x=1799181902;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I4C3qovei06j5Nw00bLaM5I0my2LNfcE1b91eLFb5fs=;
        b=WK84INEQOvhF9MeKfKKGb6gUC5/Gt31BaGAesezxb3wjjkHk280zWhg7pTGII4Lfqa
         r0SlwoJG4c53zK6BpXJI7UjEVHilGFNHLqSON4+gT6W6+Rmz3zx1aO16YZO6nCacS/XA
         Y1nHEtBzMh9Uwkml4ShzYGwEd+lCAKDY2arJFrSV+CfVzNg4f+vlrbhO/AMidGux9a9O
         oX2z42kKGxsoZLanA6INQlaBXkjCrsQ9EjTl1CJWz0ru+kvXrDRzIDT6r5i5Xrq6TbTU
         y1HqYduve2m0c3f0gL+oEwRW7XgdoVudEq2CgH0A3tlYlp/XuUtQVOeJKXIS+67DaPqf
         Jbyw==
X-Forwarded-Encrypted: i=1; AL+hErHzRiOYFYpPPHakI/Jkj0e5i8wohuOaJLAVFAT5U02k+rDJGD6cEfoHssdyvmPF3ojV6QrI0IB5Ug==@vger.kernel.org
X-Gm-Message-State: AB4q+uGMR8MlFXk/oEiTEIKD8tzqehuO/lEQY9NY/fXPwChKb+l+FSUp
	bW8tTJYR7cEoFm0IHyl2dQWVjKtVyIUT/fjzGzdWlahfdnGIvaynLncj
X-Gm-Gg: AZFdTZdMTvEtdaKkoqcCekjT2cA9v2fFvfU4mTQMbUsL4PcwyBjfSh4425b0/W3Bg6i
	sKn1LLdgRL2P6B+90YbGmstaom3XNKoC3A4avD7MrZgKTzpXL1uKHzjbKdegCiYXP+9ZGo0klQ6
	VA5B/C3c6vUncDimFaKE2KsGjzUBHXBGbYlSMbuTnH5Y3dGMSMAq6pkDgsLDxh17GdW5NOHI+CH
	dVUFmoLRVYUV33tq6aACuQ4fXgEzj6XHh6cnSdE3tEO0s2GA7P4fZBBGu2/4CfVN0M1vkvifbcJ
	EkplhGsodzIgYL7qKCyVoyExa9OkaFTN0L01RtesUl53egR3t/DHxar3KrXEl9ijQbBxCfyNjHi
	TDwkGBLbtCYCwazKf8X268mT4zq8/vGnLw3jNrumnQK/7JXBquFQ9bx4a+PFHAYqm+QOgmBZZgi
	8wOW+xP9VvwIqLi75b7TkiBW7Mb1z2EK7D4FH1V7J/5hqyEonpxA1QrXnRw74X8UedmcAk6Epl7
	wWzHKtUa0V+LSauLjJnNWQ5EINLtDJM7S55UgQOfUxgORtZv6in5VUCUKzBzV1vxwQoaXu8mIi+
	RRF402JgqhBG3r7LuBUJZ/KW6z/Mga5kMbzZmvu5jyHjMOU2OfDvGskqjRTLznlDg23BVLGAfeu
	+ERs/DR55Aahs1y4CGnKOItk0c5aIpvk+ZnU94V/TYEkIB/3G7CNNg8OveA6Tb6BOBJi3e1a8HZ
	SR1PxEqwlXHQSUV3rh
X-Received: by 2002:a05:600c:6995:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdcf80943bmr378090855e9.0.1798577102223;
        Tue, 29 Dec 2026 12:45:02 -0800 (PST)
Received: from rumirand-microsoft-surfacepro.lan (136.red-80-29-143.dynamicip.rima-tde.net. [80.29.143.136])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm549705375e9.1.2026.12.29.12.45.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:45:01 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: ulfh@kernel.org
Cc: rafael@kernel.org,
	shawnguo@kernel.org,
	linux-pm@vger.kernel.org,
	=?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
Subject: [PATCH] pmdomain: core: Call the noirq callback passed to genpd_finish_resume()
Date: Tue, 29 Dec 2026 21:44:54 +0100
Message-ID: <20261229204454.122030-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

genpd_finish_resume() receives the noirq callback to run, but only uses it
on the early return for wakeup devices. In all other cases it calls
pm_generic_resume_noirq(), so after hibernation the .restore_noirq and
.thaw_noirq callbacks of a driver whose device is in a genpd never run, and
its .resume_noirq runs instead.

Before the two commits below, genpd_restore_noirq() called
pm_generic_restore_noirq() and genpd_thaw_noirq() called
pm_generic_thaw_noirq(). Call the callback that was passed in.

Found on a Surface Pro 11 (X1E80100), where a .restore_noirq callback added
to the rpmh-rsc driver (out of tree) was never called, because its device
is in the system power domain. Without this change 0 of 2 hibernation
images were restored. With it, 18 of 18 were.

Found and fixed with the help of an AI coding assistant (Claude).

Fixes: d9cc34fe0aae ("PM: domains: Consolidate genpd_restore_noirq() and genpd_resume_noirq()")
Fixes: ebb486bed2c3 ("PM: domains: Power off[on] domain in hibernate .freeze[thaw]_noirq hook")
Signed-off-by: Ramón Jesús Miranda <ramonjesusmiranda@gmail.com>
---
Drivers that only set .resume_noirq get it called on thaw and restore today,
although their .suspend_noirq is not called on freeze and poweroff. With
this change neither is called. I have not tested such a driver.

Run-tested on 7.4 with other local patches. Only compile-tested on master
(a79543c10b20, arm64).

 drivers/pmdomain/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
index f91f2e06b..db1320911 100644
--- a/drivers/pmdomain/core.c
+++ b/drivers/pmdomain/core.c
@@ -1739,7 +1739,7 @@ static int genpd_finish_resume(struct device *dev,
 			return ret;
 	}
 
-	return pm_generic_resume_noirq(dev);
+	return resume_noirq(dev);
 }
 
 /**
-- 
2.43.0
