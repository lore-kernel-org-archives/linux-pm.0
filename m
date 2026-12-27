Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798399502;
	b=2U+E1wFAMJn7DKGx+vBJ/Li4i3JDTb/gdhan9T3p0oKyVho1zRrKrpOnj4CZZFMfO2gD
	 dzenRg8+S1zR9yJCezK3unDxM8iQVp1XcsenU+a2DCar5bPjutPFbx0VOI5sM2HIGMDWZ
	 XE0Bz6DxqB1G9EoYtf2zB8QlNepw9IBVGtznE+XU3e4NCy+0Vtr06dkrEHmSequ007CIc
	 j56ujOrFrJrkVJJaABNNS4VemstePLBeUUDrpRscXW2AsZfeHd9URzN6ZWD2UPbDArsAX
	 UO102HBTj8J56xIIRZgKIH54UEOuK0MRFurCw6JoVJ4+zzQkagBGejQrevQT0GX2fWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798399502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=geouPfY7KMOigInOEXRt/UrlN7hPSU7/v8YBbHNPfMs=;
	b=okPRDmAYuJXsxUwoHZ9AQ4evtO9g9G6f/AGwwxvoR5aR4EIYk1y9CySUktM+sPwNfLWD
	 RoZLaiYm9RzVYvgvtNcHnBxb/dTtQ02d16AWMznaVP+cFvwUhSLAIerK0OCEGFxcCrvd1
	 krFuCHHAKFzNIYXjfIMV64TfJ4IrsXUdU5UA8KTnwoS6iDitYS7o+JTQP8fb2GyvVTO+T
	 zvase4Sl8Y4JmCBJYHFAZeDWHhS7A9x4BVVzkIaO1G8/ABpC/KIVB3eQKgnlVXPHQ8+2m
	 iXkHoF0XcK/AbtsD5DogmHRNTIpISa2P87yVWrKPaLX5ZNoWVsPKfSqiX8Ezj6B61MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="S4z/y5Fb";
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CBB5606A31A
	for <linux-pm@vger.kernel.org>; Sun, 27 Dec 2026 19:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CBB5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S4z/y5Fb
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3c4a50a7f89so28143881fa.2
        for <linux-pm@vger.kernel.org>; Sun, 27 Dec 2026 11:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798399500; x=1799004300; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=geouPfY7KMOigInOEXRt/UrlN7hPSU7/v8YBbHNPfMs=;
        b=S4z/y5Fb1J9QQwp+kUvkz33yKSDaQzEYxLTFxsZXCTeI+aXDdoc2yLShLpAU4ctkhc
         EvkX1pWxKKvcFY/qBwPPRssyNxS6CmK0fWy/FkTA+TpcF+0Cja3b42t6+tFo3oKfmolD
         mYevkHvdCXAWIutXSEWUMtorLOwxoFZa2/v7FSb8Rg7uXzrmj3h+AmI/5OLh547pSUvG
         VBf4e2b6TD2JfvesoF3J/IkhkUN9PTSFcZsHluOdZMHSgh52+NUoD3LlQesrQJG6it/1
         XShi9i4qzWJoT+sTv1CM06Il5vMaCDTtMi151Mn9Sks41au3gbvt7ZEychMt9zGlYki5
         h2gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798399500; x=1799004300;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=geouPfY7KMOigInOEXRt/UrlN7hPSU7/v8YBbHNPfMs=;
        b=u/THdVfpL4iANZVSxTLTFd6FcTriE0pROUQyxgPoPWmiAWVW8bxLzRrdHqFzH1lUKG
         CDeA8pX6EOHNdu3qv+j2HU6l9mqgPT1/vqvURcXwd2lkDqQ9F13WTxbThSd2KaCPs6zz
         3AJJTyNhbOvpVfNrSbaOwK5sMGyRg9k8CmyOhP2qS7lAWeHktmvNZQ04i2HNwMIILXPs
         OZIjDGKyyk0h9tm2vkPpfZK5B/ddvLCdr6BxL03TVeekACPrY/1DIA0kyETQb3V6p2mp
         H9t1HaovmiqGVf5S0o4B36ahjomKXZ3m+pVwG8xaUeOP1NoljyVN5PpyfwWDFRQvL1JX
         VH3g==
X-Gm-Message-State: AB4q+uFSqNaB4fdoAZvBLgcDIbZrJ8WqxMMHh08w0C+Z83fz0RrKKcHO
	MP9Bt+BCubWdRoQDyM/oqvqSkj7Cf3hexcE1ecHgRm0LazXNxV2F3vtq
X-Gm-Gg: AZFdTZeUNjrF1Pksk1GSSozjoCwWmyR3QKdERn3xECuRE2JEabBAZW+H1cl6AjRFaMC
	YaJpoqlFcSm0htfZFmYATV4h1B5djOPh3h3o0BYn9L1NE3LkqOkuqlWH6MY+x5jUIEl2/laxy4v
	cDzn4e88kDGHdn7UWeS1KLp5L5zFYD20/EzviFUifjpA0D9UY02Wky/LXPcx6vwW+w6jXoo4+pH
	CR6b44ThCdBAH4qkHkrJyDjHBkOhLpbNDldVt6vG7bfIxueviv0eJte2259106VS0rke/zYSnmL
	zgpYVrbNSGazsaaX7jp36IXtuLUSUDiq6OIvwjLRXZE+zKJZ1z96vc0v5TZZtPeGOnr7jNAm7wy
	J8GHMUz0R3kgm+0fHnY9KrX5e5nqXjvmJ83UpBDGy5Uz28+/xeCKnwh61OYu70G8pGHJWMhcqEs
	JFrupzf+syFI0qEkXr2gqGWl7zRyldqK0ZxO4f3UT27STsNQL6Ep3OpgRdSDblWKw3sp5Yhoyha
	ONxd2qlselTWJ23PrKAn42zReF9XgjZjLMMtm7j10IDFAdETEKJk6aLhC9fxIGCyXP6/oq5OuWx
	tv9LJX0/u3+do1vgQlr6gf3UYyOigyV1hEdAE6QCQbh0wmSi9JYGavaeoNRNryAEBeUhpdlVvHP
	+FEyLD++mWGqXL+UxkTMwfMvcrlX/Csw9k6aQqJwlPzlpQhQQ9es=
X-Received: by 2002:a05:6512:3087:b0:5c5:c6c7:edc9 with SMTP id 2adb3069b0e04-5c5c6c7eed7mr2941570e87.58.1798399500081;
        Sun, 27 Dec 2026 11:25:00 -0800 (PST)
Received: from kutay-VMware-Virtual-Platform ([95.70.192.194])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5cd357ea8sm2401943e87.83.2026.12.27.11.24.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 11:24:59 -0800 (PST)
From: =?UTF-8?q?Nevzat=20Kutay=20Aydo=C4=9Fdu?= <kutaynevzat2006@gmail.com>
To: trenn@suse.com,
	shuah@kernel.org,
	jwyatt@redhat.com,
	jkacur@redhat.com
Cc: linux-pm@vger.kernel.org,
	=?UTF-8?q?Nevzat=20Kutay=20Aydo=C4=9Fdu?= <kutaynevzat2006@gmail.com>
Subject: [PATCH] cpupower: Initialize locale before displaying usage information
Date: Sun, 27 Dec 2026 22:24:49 +0300
Message-ID: <20261227192449.21782-1-kutaynevzat2006@gmail.com>
X-Mailer: git-send-email 2.53.0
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

When cpupower is invoked without arguments, it displays usage
information before initializing the locale and text domain,
causing the output to always appear in English.

Move setlocale() and textdomain() before the argument count check
to ensure that usage information is properly localized.

Signed-off-by: Nevzat Kutay Aydoğdu <kutaynevzat2006@gmail.com>
---
 tools/power/cpupower/utils/cpupower.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/tools/power/cpupower/utils/cpupower.c b/tools/power/cpupower/utils/cpupower.c
index 9ec973165af1..1a50518da3cb 100644
--- a/tools/power/cpupower/utils/cpupower.c
+++ b/tools/power/cpupower/utils/cpupower.c
@@ -191,14 +191,14 @@ int main(int argc, const char *argv[])
 
 	cmd = argv[0];
 
+	setlocale(LC_ALL, "");
+	textdomain(PACKAGE);
+
 	if (argc < 1) {
 		print_help();
 		return EXIT_FAILURE;
 	}
 
-	setlocale(LC_ALL, "");
-	textdomain(PACKAGE);
-
 	/* Turn "perf cmd --help" into "perf help cmd" */
 	if (argc > 1 && !strcmp(argv[1], "--help")) {
 		argv[1] = argv[0];
-- 
2.53.0

