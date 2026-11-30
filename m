Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058561;
	b=UQ8PoKXHraIc9XxTL9BAWO6VlNfshD4a2qoutiz0+oQ5XWgUk1KYLus9/lkFolnHif+d
	 xVCtRZ2pTyjuu/lD91gllqKOZWLc0RRQhqSsO8+7FCsl8TH7uQau6tMkDU6kdke6TcpaN
	 e6bbpY1ecus0tB5XLvlEMSw7L3d62TnFMKkSIF7HnDS9HM65yw1hPDg/BhWgCmtsDjKM+
	 ebU5dEehaXZ6svF70Jw9HORGGlfGAHmt/AJzgnCJlQRBI2ByohGO1Gs8jZB/l3loocDiM
	 oBv+ZbXUXotwlppT5Vqubxa558nLLjfTilmBA8h5EyRJ872kiTJt5+XkUuPsdhNA9sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c+On2Dly6EFiJXqTYJO8yGE1lRBTzL5N1H6wGagbdGY=;
	b=2U6BEliKKFAw/lxpwcVFXwEHOtnuZVbk4Zur5QF3xpVayKd7pd+S3DGJ8V7NL6GZCevp
	 PELyPpe9p+9T7o6t5nGXO84VwGs5uzHINOaPtsWdR47oym7fS6tDvZptGa8K/nGutYgQ8
	 sv8yslxGTojt5TpPGY7tkRK0TjCG6sPclXFFWaG0yYT7tRAoknIDBJaRRYBq2jlOtx5oD
	 6VgQGEa6yEthBomjFntbGNYL5PV7xZtQ6bIfE+eGDVI9kKLQwv1O4AQOYP/DpRsmAbZQ6
	 t+OWLcMN5Mq0nHz5EIiS15tWZVjzt7Xn4KTbTIgPSACHVleaaYNQ4MNNgC6pVhNGggA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7tkZ0GK;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EDE1606A331
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 17:09:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EDE1606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7tkZ0GK
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so91786815e9.0
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 09:09:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796058559; x=1796663359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c+On2Dly6EFiJXqTYJO8yGE1lRBTzL5N1H6wGagbdGY=;
        b=a7tkZ0GKWroHYGs030VEDd7PdK3RvN6r6oJ7Tnfz4V6jf10W51ePKxNMhfjroaphxf
         NRLivnnwxtnmAf98uhx3PhuxQEQp2Nd6NklAx0JTj8IFCL7/j9/eyysw5Z850Q2pm1kG
         QEKq2dvSpshs3Kh9kR9uZUejzKpCbOrXiHY3624rQKtLYNSUM5n+0gas8BFlZ2g1xlF2
         IVykhcSnZz/JgFfSt93tBfNZi/8GIRBSjBxcr9sLGv6BNMcCpMjJiL4f2VfeifgHLtSJ
         KM/dCtS5lzMWW60sc1iGscFs+MbMBaB64//qIMop44X2yqhZynM9MmWk+c409VbEGiTz
         mBBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058559; x=1796663359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c+On2Dly6EFiJXqTYJO8yGE1lRBTzL5N1H6wGagbdGY=;
        b=GPw+hdgTJhlWzUPrIwQvlo9RPgR6tSQBOdUobSeXdus+S/EC0iqEB/1asn4lOYoN3W
         5sigqSQJ/QQpgjXw4byA2unzABXfoFLNmU3zNCvOofLaH23mTeIfflxzQ9T5DFgUBZ1U
         ztLjRztp+ieVe8wASUxftyS768ajLhPp3yIphMVMwnUAghdozPG9VhDgnh1bmyp9OXEG
         YJ+DNyj4OEHuurfqxYyi1U6SwpqtAy1+e6dC35mHkYyOEbDZdt/002ZczrA4Q1vN8v7/
         B4iurO+nI10JzjVaNMhQAgRdgePHEAlbygyBWsLyV/N3I6ra0r9lj5yn/Vn+maFyqGAb
         5CXg==
X-Forwarded-Encrypted: i=1; AL+hErHIMYKVDDA/zGKs/COJ1nJu6WtbQKi0ntBQBORGWOapeCyjKvd+wfwmIj8OLfIQRRvMYmXQRnJy+w==@vger.kernel.org
X-Gm-Message-State: APuU4Z83FSnERHvB7gzcczVhkyN3RvIqEAfOxT3i/kiEkAlcpXe/GQ2K
	aQTpOliYHP9FsqAiPwWssG95mHxJlsB64Zqdplk3EWoGCchxqIGPYZFy
X-Gm-Gg: AZFdTZeABrdsYjrTjKTYOoxU4sdxglrpLdnZ5w1wxP3OXRqr/KU3M7VCQXSNDGsbM5G
	jAqgPQCG51pXDDsVco9jvTnkzDMTqa3+zqwRM2qxNwE+MxZeQ6E0VLWye1IJjU2gd9pzyMQEiQs
	JHYpnF1Hntvvlaz/KE5c7NdyYWQholy+CS7GbIYa3R58I81P2Nq+35zOKzup+0G67r/XwWyx0D7
	a1+gGs6WKKCY3+HAJVY6cVugz+EWfsZIriLi28Dd0RMD1q01wPAZYfrahovXfaP0fu1Nu8q1RGF
	6J6e6dXhbc9sLUCbq5Wiv+FZdZ0QUgP/cBCa+C58qei5AQBZmKWgaXcNBHqkEFFlXmumbfuNTzX
	zNbKoJhQoDNEt+lKM2LYil08Wq8ueumpVPCyee39z8hRu1oLFXOKZalkuNUHWi/MJ4igqfLje7S
	VTsHLqNbPHT2h1TEs5ZlKD7BlxfBMsE80vs08yU3EuxK/cPgQtTLrThd08WlyIzoqUIf337icQ3
	IGanVjN5J0yb5fnWVCJBmzCwzXLRY/2ZV9txbamOV5Ojng+74Jvwo7B005IP8DnZZZAtTFu81G2
	OrX2n6ElSdpNQbZQ+j8QGFiUsR069rOEbSZJmxZHVw+1qWj7scoCgdpvBJ824j+qlIDNnhTNXRR
	ezk6R+rQIJM61S6mWQMVTN9Pm
X-Received: by 2002:a05:600c:1911:b0:4ba:38a9:85e3 with SMTP id 5b1f17b1804b1-4bb8880eecbmr721174105e9.12.1796058559544;
        Mon, 30 Nov 2026 09:09:19 -0800 (PST)
Received: from grig.fritz.box (2001-4dd7-b726-0-868b-9925-e1cb-3b72.ipv6dyn.netcologne.de. [2001:4dd7:b726:0:868b:9925:e1cb:3b72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1009436075e9.12.2026.11.30.09.09.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:09:19 -0800 (PST)
From: Vladimir Kanishchev <grenudi@gmail.com>
To: Konrad Dybcio <konradybcio@kernel.org>
Cc: Vladimir Kanishchev <grenudi@gmail.com>,
	Georgi Djakov <djakov@kernel.org>,
	Evan Green <evgreen@chromium.org>,
	Yassine Oudjana <y.oudjana@protonmail.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Adam Skladowski <a39.skl@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/6] Assorted fixes for icc-rpm
Date: Mon, 30 Nov 2026 18:08:52 +0100
Message-ID: <20261130170855.3784416-3-grenudi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260909-topic-icc_rpm_smd_qol-v1-0-6dc5b5e97626@oss.qualcomm.com>
References: <20260909-topic-icc_rpm_smd_qol-v1-0-6dc5b5e97626@oss.qualcomm.com>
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

Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)

Tested on a Google Pixel 2 (walleye, MSM8998) with all 6 patches applied
on v7.3 (b4 shazam --merge-base v7.3 of this thread), as the prerequisite
of Dmitry's MSM8998 interconnect series, whose driver sets
.qos.aux_qos_port, added by patch 4.

Booted from RAM with that series on top: the MSM8998 interconnect
providers probed with no error in dmesg and no oops, and the display and
USB consumers resolved their interconnect paths. This exercises the
series only through that one platform's providers.
