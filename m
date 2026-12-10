Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892066;
	b=VEMHzbcRXn31tVU8pFnX8qvucBuf/XINKxfXSJVfdfuOlHRRS5IJhmjxM5tAOGKBmqAj
	 CN5tJ3fSMffDCU18tPdd3VIQUxFxa2lSO3WUeCTWLtMQatZb+eFO3SS8tDvPHtgn0jO2g
	 eHGNx4VlREDDSIpn/Mxd2yVJc2MlA/XwL1qaT+EEkyUv3OJVr0hSgz+Z7Q9sVqeocXl5o
	 V7gwLYa0F2By5cFHO+ifgy9sIt1ciNfOIIyq9vGOQa7bO8v61c6Dfad+VhUwFRmipJ3IQ
	 Hpt2jx1gh3yMbEbTujc/XopZYWi482pXB580npdCYcnaywaZBnwLxC/ovai3IgkAViQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Uqjyr/NJrZSofmPUe7WFuA0eF9NQHgr/5/JVeQDcl2A=;
	b=d5yQ9hqhQ0xngeqgp/s6ysa8NS8QenySC6l9QfQXwcbQ1GeWxDnbevLNK1TaOdfrangn
	 i6FsbKUZ2RlzzlU9eRfdwhAf2pK6Nclxkvxk0HId40r8goOBGCnZl4SFjJJPT1RI/+ylf
	 iKHc7ryikCkkWMUlV2ZET0bvrivJXnbKQNU/y1SkNyh2e7EKlLO0CpZpLnbQISeVS6X9s
	 386/WJpYTPYEpHEmT7+dPkbpAgdqlgkN/u+4YXkcIMsDzDHMpLI0Ay/cpfim6jMX6aXk/
	 H9+pKr5+4//g6S/jjzB182It5WQX+PZFR7ang8pLSTzTunhc5amiRkARE4k3cNsUxEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jkoIrORi;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5500A606A31D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 08:41:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5500A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jkoIrORi
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so3764925e9.3
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 00:41:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796892064; x=1797496864; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Uqjyr/NJrZSofmPUe7WFuA0eF9NQHgr/5/JVeQDcl2A=;
        b=jkoIrORidujcwIxrFy8laD8FmqA6IKskNLzMup4dpvnD8R7xtJy4sjt3yWcpEZKVAL
         U6aqOjfS++J/K4S2tkOsqMuEzOdcjvudnVwKBu3LUj/HFDpUvDn60nUiBmf2UBu2cVTf
         DMXjXhvqGLL5uH2jjSjzM4syJuo7yA4L6ZaBseIkc12UypVjNu6lG3RYksDjFs7V8Pe0
         EEJW7LHs0BuzDH4L/c0XzKLpQSmKaePS9mCK4ao0n2tODdFa3VK82i5bBuLpT+Qp2SkU
         HQvUGw2+Y9fcYsroMx8CFNmmCVWASaxAH8m+gtZsrsgP1nygpF8+6ahZ6Onb+Q9b6Shf
         I6mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892064; x=1797496864;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uqjyr/NJrZSofmPUe7WFuA0eF9NQHgr/5/JVeQDcl2A=;
        b=PrZ+TMzhXehXPwEYpsuZOcu5JrAkJoZ+G8n9xltu1Lih1AvGFK1VFF68NR0BeJoLiM
         uadU/ocSNqc4WcRxyUKzqHS25/73hAsDrL0CjoNVW1hW62rY/qmDsKlY6QGPzmJYZQzx
         L92oLLh1OvMgwwqbZiLn08sRN5hdRWV/9C68nZ1ob0Hp8wDYKQlqXqHjm/dA69R/vW58
         nn5Py6hhJSTPkYfuxplpe/5yrqHui0OFl/9yAplVi6b7Wp2DZ9WpFBKSpFpKaVpHkNl+
         mrIaVFyAW077ZUI22EGeUs/OyUo2zImWmlM8zRVaav5X1tkJ8VrZzhaDYpT0MgtFAIRu
         xxTg==
X-Forwarded-Encrypted: i=1; AL+hErHvYsM2hZ3QRHUtFMaup1FM4WfQyxCkgC1fULxfTJtS809VMD6AiEczcBXrzSknkXsEvlnAkdrfyw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/yUjX9O6Odp1PrQYv5d1uPAVZG+h1cKbd5mU/53sHZ1G/bELWY
	V/5IiBhT5EC7wRq+XN/DvYSCSXuRVqmLzj/SGPabd00LRvTcbFtYAYHfKpVCCnQhQBk=
X-Gm-Gg: AZFdTZf/NMjjdSsLrIYyRE4NUaIe3gZx5m+DLLCoiGD7riG9LsGmS2V2QHGCge/7HLt
	Kw4veTtOfk4uGShgCr/LixdVBa7HM6ud5/so9o1cGqhT+TBpAeBp+v6UomzqBzRDWENKGoR4JFA
	5w34Tg8DJU9coH6IVbG5dz2DsZp0FEiYTR1Z1QkyrMeGouyY2ERAUPRZiMzqnr96VyDEeB4XSH0
	hPPQqBz2V2fyeF04BQbY71+FMShjc0Pd65Kd4hH0IZghNnrQojChcToiun/Xo46sxudTvojAaGw
	/sbSa8HNcpIHBHY/4O6/c9CBD2xVxjHkDSN9oml1cThzjwamBER5hTrcQj2t75/O6SyPiMsNAVR
	H4jOqpYQkowDQhcJopHVClaNAifYxWu5VHKq0N3Vyz9xAbotryXbtmAfgc+s1zdDpd/Wdo9Ysy1
	Kf113PSIQp5Pw1atptOPPtK3jLU03q+Jo9EqZOMTJbIgDsF/5oRDk2QxCi0bf4lTc/A1XZI1kxu
	IDLoULG0qLKcX+TcD8CjAKacD+AkIrR/AKtF2YS+oId+E80cKvouaX2emKXBo7osDFzZUyiZu1k
	0Cp1u4PAV1maU3QppSrYby0tZ2zM94NBS4vA9XDVDWTpo+2b
X-Received: by 2002:a05:600c:c11b:b0:4a4:4d57:8487 with SMTP id 5b1f17b1804b1-4bc0ed2f058mr70225935e9.5.1796892063402;
        Thu, 10 Dec 2026 00:41:03 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc22d52ecbsm6314985e9.3.2026.12.10.00.41.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:41:02 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v7 5/5] rust: clk: add `ExclusiveClk`
From: Jerome Brunet <jbrunet@baylibre.com>
To: Daniel Almeida <daniel.almeida@kernel.org>
Cc: Maurice Hieronymus <mhi@mailbox.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Danilo Krummrich <dakr@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Michal Wilczynski <m.wilczynski@samsung.com>, 
 Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-riscv@lists.infradead.org, linux-pwm@vger.kernel.org, 
 linux-clk@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <F2AFFAF9-6183-4A25-85D2-D0278241F016@kernel.org>
References: <20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com>
 <20261209-clk-type-state-v7-5-98ad23e9dc4d@collabora.com>
 <DNGITYM44AOC.13HRWP5CDE3ZP@mailbox.org>
 <F2AFFAF9-6183-4A25-85D2-D0278241F016@kernel.org>
Date: Thu, 10 Dec 2026 09:40:54 +0100
Message-Id: <179689205427.3916230.10839602287104560653.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=808; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=mRbJQHdN0jYEN+1ouhXtqCbntdwQIegw00FrmEWRbCs=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNlSqdNK4lleWV+aZvlF9E7CNNV9b+KybtyWYVeTOFbKe
 //wrAuCHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZiI8H5GhuldJsUXz02Q3ryn
 mu0vv6py5EuWGZs/qG+eZWW7wEwr0o/hf7Tkmjx9jqVlElY1/n8Cd/csK7zzU5edlVWqaRHfQpk
 gTgA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-09 18:37 -0300, Daniel Almeida wrote:
> Jerome,
> 
> > On 9 Dec 2026, at 18:31, Maurice Hieronymus <mhi@mailbox.org> wrote:
> > 
> > On Wed Dec 9, 2026 at 7:58 PM CET, Daniel Almeida wrote:
> >> Based on a patch by Maurice Hieronymus.
> > 
> > Sorry, your question on v6 got lost in my inbox. I'm happy with the
> > Co-developed-by, so feel free to restore it:
> > 
> > Co-developed-by: Maurice Hieronymus <mhi@mailbox.org>
> > Signed-off-by: Maurice Hieronymus <mhi@mailbox.org>
> > 
> > If it goes in as is, the "Based on a patch by" line is fine with me too.
> > Thanks for carrying this forward.
> > 
> > Best,
> > Maurice
> > 
> 
> Can you add this on apply? This version came out today, a newer version
> would be spam imho.

no worries, I'll take it

-- 
Jerome

