Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790243;
	b=pxgskXU6CQTMglbQsM9VfCfQOgsstx2DZEpZi9nfXEVIUuUJMeGCynb9Ciesy3EtP5Bj
	 LXpdE0Lb0QGIfxEm+GSInA56G+Kpu0L/XHks8dSQRKfPnw7cMr0by3kfF3UjMOUIJwm+9
	 3jlc7d8qL5QxwU0ToyEavOEDnvM1QOC7ndhrYrl0TVCKoEbp4VA8N1W46eQQasmrmYP0J
	 +TCXIZIkOmOxMaJ7hSkXqRWxBx6B84+X5K3KGo+UGOQeRgAk08wdjCOSE/MIktm/zd56e
	 zG2jrSXs5CB8g2bmgdYlbseEvw8J6jvZBzeSwpW3LbWxMcQfYB52Frya0JuTfZS1THg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ixkt59/gQ7SXLXGbYnPo0ZoYOSC2Z9qGsXOHRKS646U=;
	b=tbW67C4MiFXGzXwYB7ojQa5/0I4HA1QDoPDIzjDr3a+Cl8YSL5YC5hHvPjINyz753ukf
	 FH98SEougMfv7ZoDbJsLzhjSWi87DTFP8tbDSZ5JfVkmCJJzSlozSn2GZTCJn81DiezNL
	 9dLATf7DvJ0LFBrkiEwzd93Vew9Sdus4HOwb6D06C7LzS1WkCqGurwjlPNv8QEtOD7Vru
	 SBXnVAhmUHPQBBJA3oeI1f6kTcb3l6h3Cw8Jovzk4aPY1wMQZNqqBF9YFuJotfFG5a4A6
	 SM1JcYfHhFiHBzd75kBjLe/MQOsB4/UfRCvAUjjyFxb3bIj8zQIA+0fpc+4TN3E98Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eg8xaa4w;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D60606A683
	for <linux-pm@vger.kernel.org>; Fri,  1 Jan 2027 07:57:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0D60606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eg8xaa4w
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3c3a4fd22deso66627201fa.3
        for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 23:57:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790241; x=1799395041; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ixkt59/gQ7SXLXGbYnPo0ZoYOSC2Z9qGsXOHRKS646U=;
        b=eg8xaa4wCCei6EisW434P4ExJSTx1dbOhr7Q8r3l4W1KnEaKJ1rlUkPazszWhi0+dp
         ZEHFk119oB/g1BZoHeXUxHZr0dep5wEGOuR6VNR5C7DkCWoqfgoruR+3rgrNwXu8mkqp
         GK4l9MhR0fEmXvBNKLbnJFo33s9gcES96DQd5DE8iKewbJcge81ujZ+7r8S2L9L6FDH/
         MtADrKHnEzk8g7Aro1CGFq2kXDryOeAr1BeGypXfrTbxVBX/QYRJVwY26b7BLp9/xydB
         XCvGLv+6lRh/9py90b6DW6C/Yof0qiB4jGKQwsaCwab1VoBLoZMUM9bfsJVPyWQYjj0G
         ZMVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790241; x=1799395041;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ixkt59/gQ7SXLXGbYnPo0ZoYOSC2Z9qGsXOHRKS646U=;
        b=HsMoz2k8Z0GaPrjejVOX/UXWmfWPQtK+2fMFIbk3gJPx75GMjAnnwkn7HK67b5IilW
         9GPSRR1jE4GgwCF+sKQlBdMmGQWISezf1zJUIAGWdlAo7Fvxqd+O1Tb3CH+LhJ60d+VM
         KzVUMvNFNeq1gGkDhnKeTnRg/KfRaJUad+W22PYZpQimkHKVVvmalpyExf0hz6Rn62OZ
         EC/VmQVOtqiiUa3oQr7F+U9gAKRNC5YVYZe3F4RVRnOE6iVd1R61E74WUW0571GXf4hn
         x/Dz4Kgt8HrLH0g7ddNu0V1xokaxOuOqdUfbXLcqgyNzRWeqr/bytDWorIz9G+6CTQFn
         yGJw==
X-Forwarded-Encrypted: i=1; AL+hErE0kHDYWX/mOpfpChwZp0AGB/zlIpk+rkMWSJ+X2Lee5+Ckgp8dk/kjGx6Idos91evya5DwRLzCQw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFcL9gbASHQuBeiargPggI/g6aBL4Nekr+xig4rzUckn99ezYv1
	3KmyDtJ+xluH6UCsUNZOmNj8PuFqQPZ9uSMV93NoPVpNzui2JDtLnv33
X-Gm-Gg: AZFdTZdEo3GV2yvl+yas7v9usJHYglh3i2lqft+re5XmSkN0WWLVNapMTh6/WI+b5Ct
	atzq6ZaQp50ormhvinMKw/0E3JJlIozPOrAq3HKsQLWe1MBmJa8rMurpAJZvz5cr0lkzWsEcRN4
	SivfLRWZt/5S9bC6kUXgPiOUzcbk5Z7vcWxpM0WgrWuwc9u0VHO6nuQj8oe84VPrCEFNmeyshg6
	5Px6sfeHyOia+oy3ALGdk21Fe9En876u7hCJ3eA6gPuT8/jeEnx5TnxPAz8y3ApWO6YM2zOjYgg
	NdEofdvFPLjKDmEs0w9wv1nT/zSnPp96/XJUKzNflq2MWbqrE8xFHZMszurofdzr02+5wQRLWXr
	q7/k0uLH/2MfzTogc6tzwuMcOA/6Z0XKHe66jlftLAllWxE5IT9Y3o4Slezp1LGvtj/BZG731JK
	Fbzu6v6FPANSMg6Rtbvl1g7XPtUBAAWoxqGBRmOAHbnJxSjKp+v3ftUtxj6V0G5WYRwjB0v6F3f
	F26+cygMsj+Zg6/+RgztXzWjW7OBJrTout5BDG2DYLMT8DyALxdnXgCQgefuc6Ij1+/vwRXmfag
	Ly2vaj8TY6Ld1MfRS0x5NBKvUTldzKAe5uD+XyzesCc0NeB4Shk=
X-Received: by 2002:a05:651c:1593:b0:3ac:efb1:6def with SMTP id 38308e7fff4ca-3c253b5ca59mr72233201fa.12.1798790240677;
        Thu, 31 Dec 2026 23:57:20 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.57.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:57:20 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: Lee Jones <lee@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-leds@vger.kernel.org
Subject: [PATCH 0/2] power: supply: chagall-battery: fix LED and polling errors
Date: Fri,  1 Jan 2027 11:45:54 +0400
Message-Id: <20270101074556.176-1-liu1298662399@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch 1 moves the Chagall LED I2C writes to sleepable callbacks.
Patch 2 keeps battery polling active after a failed status read.

AI helped review and draft the changes. QEMU/KUnit injected the errors;
no Chagall board was tested.
---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7

