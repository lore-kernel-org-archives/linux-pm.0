Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695483;
	b=0al8VO55fcCFmNCmwvwfAh1hg6aGChmTrTHrusgRw+GeaLGOWjj7RupT3o7aM7atTxUA
	 eQcQd+w5VS7sICGO/K6OBA6Hb8W3KX1vVFziV5FHrzo83za6yXT8Y8adkR/ggvFTKZb2+
	 cj0B2TpzTCrkkPyh6v/lBmMrVGmDtlNhG1oHWOrRzha/sP74pGLgH33qWledvLRWY86UK
	 OTBMBpYTiGPffA6RMEadmrUwYQ24kot9IhpESHynhdzRlvIKKW2NQ7yPR2ewV8KMCPRNJ
	 gEUPvkSXZC7atzIpq3nPCeA4LpNIFPaO32DTteL+oaFLeDefbjjVt8d7bvQ4d/VE3TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Comparison:X-Evidence-File:Content-Transfer-Encoding;
	bh=vhs1QR0fkyBRmsQfPHlDlyg4fqA3KWlOH6I2/pL5Sf8=;
	b=MltVCZw0O9IzjrSYD6MQgC45nlLCMJx/r4UpDaEWJEaR3FEur+sr9gRyuWoCsnf6g6GH
	 WBi4ecrDFG6qsNzbfKFymny8OEfD+3HJvCICMI4B5TchQ7dZvVSyeuTXNeRgpymUPPFvZ
	 yP51oOvHzHVPBYD/pTPSG73em6N5AWr3OBauGCoE31EiIpHS0bKyBg8kA5AN0Jcgb4/+Y
	 kyyBywsMoZGSapibaZ49x0AQ92X1/HhUKU8GNG9MteDYPggwCJqS8GeExm6eD3MrMjmrF
	 AES8iFCP4giVWvlTuLsvY3jWCgx7JGeFazlNMDJe9qsOknsAWGBuixMSEdD8tHykrLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oTSuKZT7;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93468606A333
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 15:51:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93468606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oTSuKZT7
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso1354237a91.2
        for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 07:51:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695483; x=1798300283; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vhs1QR0fkyBRmsQfPHlDlyg4fqA3KWlOH6I2/pL5Sf8=;
        b=oTSuKZT7C15qhNXwvar26isZsvAbC0ppXnKO/ZSxDJKNyhBcyCtTbswUqyxG/v037G
         ij4DOhLeG/zLFWrmIXxBT7lI7WwfzVFo7qZTW6yPsAmKjXjG4wvZYWK7IPB7bJ6Qvkat
         /3Hhnd2jDypfpXB0OPk5goBXEfLPeZ+Udj6VtXLKaOQLSdAYvtCktWSIm+vHdLbNlWaE
         +0OnWHIKGGKYHO6BlyacmMZfPgmicOs/R2w2OQvn4vgYNrcF5SFMbgCuEGMEWRPuEeML
         zHvXjJ0RiBLaNG2sc505jmA9uZI7wt9PCXrv2kQprFYk4HzjFtzczwzWuD/dWIuYDP/h
         ioFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695483; x=1798300283;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vhs1QR0fkyBRmsQfPHlDlyg4fqA3KWlOH6I2/pL5Sf8=;
        b=zhQrBlcgI9/I3B29RUoWsyRob5Rm1oAplWAgn3jOPyAWAS9++nTUNnT6ljQ4mGdbdf
         fhr6XdNTqzk+uE6jNI4tHNxpW8X34EcbHObNbFyrrph2e5QGXIjJxpRUOjgFcJzlN8/I
         grS0PBOJQjRK8zedlb2q2e+yNKV4zwedQfLWrmJzMQi4mYkkcDkTmMBoUtu/PR+jEotg
         WP00CLwXFhx4aqgEuEHze4+to8ueIBIG53P0heedJX4+/llVfxhZELvrLUnkyS7n6/Fa
         6avg0p6pDyijmjPzYMt7RjZPgFB+DqTiY6yzM5m/aGugS5Db3JdPGVXcDxd4roFiRppy
         WzIA==
X-Forwarded-Encrypted: i=1; AL+hErHmmq5CvUnFFQhbrfGiKVnXD/KQjh6EmN65qZBeZJB8A5WEwaqnBH3Y0hkaZTZZ2vXEI0BhSe6tsQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFM2MULwgphCO81FhpzNL0ZDcuyEchOs5dYGw4+OculnECslQVU
	FaxNA8L/3wQKI2MqyOy4/a1VG4TiKvOayB4C9nwofNvLJYUcs1+8DxUo
X-Gm-Gg: AZFdTZfT4Rd5c6NObJrcCTj8RIjEl7aiedLN4w4fY0YoumyPgwHEYVgqGkMm0mGEPzX
	0TroVTSlVWzwb8gmpDjBZ0HiYmqYo1jmzeh0qXdMm2FVS9tMecdrjJphNZxrPNwVonNLojI2GPA
	hQzsd6OZ+9IDmyEn8pKo7BtdvS+l6L8D9ofrJOJEiYHD+CYPYhWiBSHo2CYSFzg5a3nxy9YMKxJ
	JizZrVhnqbzqfEb1F96wyxyuVeTo19BIZSjtqyeRn/4jP2r+7vIwXmB5uqzwso5f/ryhfEiyc8T
	BZvWhL6VSx7xWE6L/iIHq4Avlx6g1QltZ7MoSoqW6oBOwOhn1bA59ruhOyvXkSf3UHZEwSKx+TC
	0iTu1FZvPw6+r9bR+75V1KDzOwTSfj8ynog40z9AkJUPoRIfqowC8h60APIldGpR3AA5pah9kAP
	mQgOMQOU3/ygIhPSU20sQKMjVyY0cfBUcGlY0XjY70QH/6kddweEj3weoKJZFyam62OlwcXe1ua
	a6KG5P4cFYEVJQKV3cNUFgRkkgQh4vcclrgtqoVBl510wgKY/J32hSDWPsoo5dnPMoORm1OtFgN
	SczYxlIqcS3bd4LSgFucDejqJIqZReaUOaXAWqNesmRdnxrbSXnDQKB7JHkNasR7suko0SzxVkN
	FcI43O5+lbPiUjCHFml8lHFYqL7Bb
X-Received: by 2002:a17:90b:48c6:b0:3b9:a628:ac20 with SMTP id 98e67ed59e1d1-3b9b693663bmr1727526a91.35.1797695482794;
        Sat, 19 Dec 2026 07:51:22 -0800 (PST)
Received: from mi-HP-ProDesk-680-G6-PCI-Microtower-PC.mioffice.cn ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afba3asm4499260a91.6.2026.12.19.07.51.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:51:22 -0800 (PST)
From: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
To: Kayra Cizmeci <kayracizmeci@gmail.com>
Cc: zhidao su <soolaugust@gmail.com>,
	peterz@infradead.org,
	tim.c.chen@linux.intel.com,
	vincent.guittot@linaro.org,
	mingo@redhat.com,
	juri.lelli@redhat.com,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org,
	lukasz.luba@arm.com,
	rafael@kernel.org,
	linux-pm@vger.kernel.org,
	tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com,
	sched-ext@lists.linux.dev,
	qyousef@layalina.io,
	christian.loehle@arm.com,
	pierre.gondois@arm.com,
	sshegde@linux.ibm.com,
	elif.topuz@arm.com,
	qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU has been idle
Date: Sat, 19 Dec 2026 23:51:13 +0800
Message-ID: <20261219155112.2897928-2-soolaugust@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ayVhnDvtQ9_dt1LH@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org> <ayKY7iNsNdyvJZuC@vingu-cube> <ayKdfqM1CY_RKCeT@scheduler.schedules> <ayPjyQ4cCiAp3t5e@scheduler.schedules> <20261218034436.1221943-2-soolaugust@gmail.com> <ayVhnDvtQ9_dt1LH@scheduler.schedules>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Comparison: actual se->h_load.weight at unthrottle vs the equal-weight assumption (stale weight)
X-Evidence-File: analysis/v4_weight_stale_verified_20261219.md
Content-Transfer-Encoding: 8bit

On Sat, Dec 19, 2026 at 01:44:00AM +0300, Kayra Cizmeci wrote:
> So in any case, most of this is from the stale weight. And weights just
> can't be equal just after tg_unthrottle_up()'s limbo loop. So your tests
> were not on equal weight.

Get well soon.

You were right. I re-ran with trace_printk of se->h_load.weight at
unthrottle: nice 0/0/0 gives 1048576, 524288, 349525 (1, 1/2, 1/3); two
tasks give 1048576, 524288. place_entity inflates by that stale weight
(-489380 -> -734070 with weight=524288). My "equal weight" label was
wrong, and the final set can't match the snapshot even at equal nice.

Thanks for the correction.
