Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366091;
	b=Cl0AVfHqbCnGlJnmZAoea/7IOD4qJqTqrp4OaP5hSbqMiXloERZcgDLGIQ5c3ncRlFVR
	 PXghMUqNNqvIMLkHbiQFMaOmUoVCevPVb6ZfmlT9AmAhFSE/vq9Be5J4ox+QoRGlDW6xs
	 TCXPxbEcO9alU1w+zuyyv12ZkPfGPcy1jS6ud3q1xdLfvc/VpQ1ZKFB9T90sk02u2NNHW
	 IsxTI6ov2Pz/oqgTryKZVN2a17ZFgQF5va8amtsejA3yUnheI9lYp99fLuWLrk6/pd9sM
	 LR3NgJ73gpJg1WjBB+wgmgwDWn6Hhc8BQ8wZLkXIPjhmHF2gbarhUsx0hWjio4GT/2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=QBNDKaYA79i4awbeOxLv7kEgbZgiM+U3+qzYO+Y+0dI=;
	b=j3lFXgihyooMBjVCOrb5usFpXwJKiUI1TwkSqqChO3NFdd3dbc3DMjEeL27B0fjIjS3M
	 z9u7Y74oL/rqe25IHitOU0aiL90NOPfGsG9KA7Hif1KanPHaOXjDyAPfyiRukPtGn8HW7
	 SBkR++sPBiLhNB4T5m92UMblzN7UhxrqZu6cDRg1rZL4lnifnCTiwOkLtBaSklldVr5jB
	 NsRfsHrDz8Py3odN82MambP0OlU3JMCrUqD3LHlvvjZez/KyNJ8gGqfN/DMjPmtOHryQ5
	 +XlPjFFEHYkAGBy9S65355qHPFxAZkkdiSjahoo6G08B6Fsd2G1kNkKVpjonuo01iFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="nCM/FgqH";
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4846A606A31D
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 20:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4846A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nCM/FgqH
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so596907a12.2
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 12:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797366090; x=1797970890; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QBNDKaYA79i4awbeOxLv7kEgbZgiM+U3+qzYO+Y+0dI=;
        b=nCM/FgqHR39zGawGNQZlx1xFJCGujsI7UdtDMFwAp/QV10MCBT7AZwjORlkTaqIWqL
         b5XliUQ01Ybft/QR2KjmJ0zh5SOLlW9Fpa0hBXxpRMaLo0JQTUhpcdELkI9kLfTozF6Y
         bUSvhZB9M44oE0I2OvXp8YHmcuCjwYZKW0P4/EWwLnyV4SsayUp34mh5c2WVOPUSgZUk
         VOphDi1m0Avu/SOJ2vwHLH1G1rJ2IyJh9TV5RtGVCYtZ0fGk3TdwRT0T64WbAZvtZyRe
         HbITO22dFOTrvmsZ5Eq3Og74MxtqHcza1rA3nBqptzliKZejvUBsFL3T6afcfcaLYbji
         oDYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366090; x=1797970890;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QBNDKaYA79i4awbeOxLv7kEgbZgiM+U3+qzYO+Y+0dI=;
        b=fJvF6bamUm9jjDRSm5tVbFTdtizQxUnUUzKJxqFGdNOnpC2WnxUDLcswWAz4tIzmWL
         obqCTmr46r7JeEfZpUKpcyZXK8KLrzCPfYmkj2k7DRoGKI4wUwT2WB9QbDFAPw3cgcg0
         s34VKq3j3t/eRTmcDic+VXcPyXxSOvb5ilC/dYTEoplv2TnAtKIstDngj/UhMK8ymVwE
         63/4F4pytpNkkExEiuqt4v5S4a1lgMesHpFk8jZpf1i5COX5Kqp8oNj5WHF4n6EDvrda
         M2SLgQphevFUyWUIrLDzrPXoYA1Z5vzDhuMaTjrbx7w78z0AaEaGBuH9z6Uj8BVtYzMf
         F0PA==
X-Forwarded-Encrypted: i=1; AL+hErFD/dNLJZPZVpoRioTjwhbCbpjPxICoiD9r8zZJpg1I54CZfCzgvMzov7XXi7DUlKuSx5q1Ut2ZYQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFuEdv9Pk3jY0ZtbSkAe0ZoJHgG0RSp1GhZdECD8+eHPT5HDWqU
	6IAlvh/2B+N6PViDeR4nexP4xapiZjxeF3TZzqfx0zohxjrhpqEg+s4zBhkZGZzXwcU=
X-Gm-Gg: AZFdTZd8ZXwn39+8ow494TmvfJkUETAv+VF7fLqFTugBF+w4OYbiDXcm0vPbL17K5pe
	dYyDRhr7S+mVImsSCbY4TkCr/1ZTl8E/RKEBOCnp5ONNCwOBNlZNML7N2glmMVR6lwGBFRokRpR
	L1P0BFSLFkwCoOxxqHJmvdL//YinYyRRSGqMEnWIMHeLHTcDkbJoyutTnlXQvBZkBt7R1iAky91
	EGbgACj/wa4+eRycPx+7lW0/U90NHh7VvnZUqjA/5YDEPyPZPpOe4k+RLruPO1Xd5lXLN3UpG5K
	tMqeNPb4OQz3XnyfuorcOCfsQ84iJkYijCE/yTl4HL2XW/6VHhU4NUM3TQegzjD9z3B5P9SuoOA
	sWKPSOC0OD8fazSvRNyzxK0K+jXY1de3OdUiUKxoMaHWaon9cSOHhYPvAEEzmGV37xnaIVrB7zM
	MBcBX/7MuZXppVhZLO1rmCitvCHvPt2UEqIh/IR2Iei9GiKqrGawZneoPqw48U920+rpbTvcMo1
	0kVmfMKinQb9I6knbNBe+vt8sFM8QNXc5mKx+s0yOWqVM70wmVa+aChhPaGZZDHQXl7TQnMN9x3
	vzbBlaDzdGOgCBRf1iPGplQoof8qupDw9pWSvM7jj1ptYuI=
X-Received: by 2002:a05:6372:4584:b0:3eb:affa:32c9 with SMTP id adf61e73a8af0-428585ff141mr48200637.0.1797366089648;
        Tue, 15 Dec 2026 12:21:29 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-ce3dae66eaesm244496a12.8.2026.12.15.12.21.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:21:29 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Ulf Hansson <ulfh@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Sudeep Holla <sudeep.holla@kernel.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Christian Loehle <christian.loehle@arm.com>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>
Cc: Scaria Kochidanadu <s-kochidanadu@ti.com>,
 Maulik Shah <maulik.shah@oss.qualcomm.com>, linux-pm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v2] cpuidle: psci: Allow domain idle states in s2idle for
 all CPU idle states
In-Reply-To: 
 <20261117-topic-lpm-psci-domain-callbacks-v2-1-744884105846@baylibre.com>
References: 
 <20261117-topic-lpm-psci-domain-callbacks-v2-1-744884105846@baylibre.com>
Date: Tue, 15 Dec 2026 12:21:28 -0800
Message-ID: <7h7bhal2gn.fsf@baylibre.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Hi Ulf,

In the v1 discussion, you pointed out that genpd needs to know about the
per-CPU idle states, since it can otherwise select a domain idle state
that doesn't fit the state of the CPUs below it.

While testing this v2 on a TI AM62L, I was able to reproduce that. When
the CPU's power-down state is disabled through sysfs, or excluded by the
QoS limit while a domain state is not, the CPUs only enter a retention
state in s2idle, but genpd still selects a power-off domain state above
them.

In OSI mode, the TI firmware rejects this state, so this series still
works as expected.  However, s2idle keeps retrying it until wakeup so
there is lots of wasted cycles repeatedly attemping a PSCI state that
the firmware rejects.

To address that, I've posted a separate series that lets genpd know
which domain idle states keep the power, and which devices (here, CPUs)
are suspended in retention, and limits the domains above them to
retention states:

  https://lore.kernel.org/r/20261215-topic-lpm-genpd-retention-v1-0-733b7cdacbd2@baylibre.com

There's no build dependency between the two, but the new series keeps
this patch from hitting the case above. It's also a first step towards
making genpd aware of the per-CPU idle states, limited to s2idle for
now, like this patch.

Feedback on both would be appreciated.

Kevin

