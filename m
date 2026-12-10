Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892074;
	b=xE0Pn2VDzdjbYkf/p0J82akIFzoq6Z4GPMTutCwOuNoNBePoy0Sk4qZbNCk8gcuaGv1P
	 WLrSZ7mmzXk9s8YeiD4QyTk9RqldVOuouywLNEcMwOmTe1iPoRnhnpo7m8IktZVC5eO+J
	 FStOfVEsbwxeaZ/hauqN/vcv3AK/xfzimcQSXjVYNzvAl+Uj9TBUrrrqgeuhSyAeAUtGU
	 SHm748CZ2L2rh8kgQTedvy9tkpzahO9K0XepR8jF0gkiPsXyUu0Hr/XFgWsVZGBRCBKTj
	 KTKkoHICdFwehijEf1pHII1BanimBvzINTyenDObU83t/y70hBshuR8wn9dzcX56qcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=TBZ2gd27lZM1AD+RzorLGvDqqCP+IDBT+xBRqo2eZbA=;
	b=oB5VgjVN1IyLnfM+HqvIW6TrH7lJAB3pG2wWqMjXjczulldw9+w+OTV7L3d/rgju60bK
	 iI9X0f5cQUfekknyszxU7ElGizVvqRl7qjmx90RMcdX300gthXR/l8VqOVFsn4Om5yGKd
	 exe76+kx4qscXKypZmAZ3aJfNTkC8WkLm953qLhATBXezpcgGaor3l0cjdW0C3fezd93x
	 SDGQkxxlmKtyrU3LBWCOS/rL8LMfNUo7uqWkvs5R8Ujl4ozjeaXoxgCoEt7eqtHAsfyRo
	 aNM2dIs6EAppNMfFZHKb6eiPeFIJ/HPpPtvkaIimfbpYK2Y9AVTJZPNNSB5G1AN5FVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ENzW0eRw;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE87606A329
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 08:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EE87606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ENzW0eRw
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so15028185e9.0
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 00:41:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796892073; x=1797496873; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TBZ2gd27lZM1AD+RzorLGvDqqCP+IDBT+xBRqo2eZbA=;
        b=ENzW0eRwtfbJFyzCoCOrBPrccop2u9Ynp+KSJftDlXIV7enqVfk0UjtSsqnEHmXie+
         cXm6j3FbK1tSZ89w0N/BzjilfslFOYtpRsBj2gy9kSGel2NhZijfOWLrtPC6v24/Qhj8
         S5ycmw5Ukyw73oLjVRLfiV3CX7LA2FXK0N9pU4f4Vk9U787JqYjk8aVgrwTnri0VuG60
         dsfcgd5MzU/Z3Acz4fzqk0qsjAowW98nXat4a/M0ywTHjXXWOxrfdMFW4rqn6cPJIX3d
         9VpsvLC+8FpgPu+oY+DOP0Di4/M3/Kebag2Had9OLP/5XuU46L9OkijXIyM34n/9aAiz
         Yy8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892073; x=1797496873;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TBZ2gd27lZM1AD+RzorLGvDqqCP+IDBT+xBRqo2eZbA=;
        b=JDbUdQa/T6QrwCCUFHHJyAYjUgiTOeXnSjCuepfdOeMdpS1IwuLYGilmPDMWQ2UcDq
         97011U87EYt57s9avegU6wzqi4aqm8uLj7eNxv32rbfe6wGG+XZe63jDqvdq8n8HoZWY
         CQMAqKJVL68Utp7depl+ROCu4Og9HLTS9C7EkJ4AZPwsemIEjQrHWK5nPjDyA/3OCEIe
         awaEOoo3+RFaD+YgugYRSByMWn0hKnMmI4gP56WoicPG/mnP6H5lkOl9jd4DXnqCqLm1
         G0mrCrPpR6Cy7ARxAFmmG0k8bJBMB26MYxj0wXRDePgJyrDwM7n/Ji3EEffCLraa2BqN
         qVAg==
X-Gm-Message-State: APuU4Z+eMJoL/eQKHqciw1Fg5+V0KSfU5AmRM1h8Zw1Ay5Ywwjh1IWMh
	Bhs/d38Tm5LmQWw9siAvPzIgzdBrAF11d2j4z7E5DRDIbQNnLJ+ERPKmgTRJasZzLhI=
X-Gm-Gg: AZFdTZfPSBiBerVn3IO6eYGzlujD1G71fhBvpfs1jwMWp3VZsy3TbFmIw458kkXBX/0
	nL20mk3mNVcn3PpMMzFAdjLcsotyYz3PzXFKT0a6XTh6EyEJNVxhmN4hEt6y0Apkv1fyZp96sVk
	k98swGue4EfE2XpOquiYs75TQcwzFKoTKxBdsFlHjgXYUfIGYrJvVczFyk8pXbIFmspnjxRXJBL
	bfON7SnLBukmn2Jqn4E8J3c1YNtTT5bdVeHxR6qwAGesvyQRy6tu/dXMP+9qTwTH69gN55q1no/
	tXR/tWMYUdSITkBGKXdUh/QRFpiALqfTMsLeKZCVaGUCcEaEzAeXYJCBf3OLA1GHaCHYwr5Fuai
	ee2eBDU86gz996rKdaYU5jqpr7rdAzJuU0g7jsbr3oOocylepkvEtUTB6AeY4YyzMCel2Q8Svv1
	4XCvNMUR6m+sW8PZVXaFdt3PpLuhQ82bwFacBUrPl0O+XEofRqoIuKk56vSs0EfLuD6AUsVtc4l
	CgtrvHcqRwNQhabebhV4oanNQWCgGw7PRY0Oq4jj9DxOZlrpVz0KwllvCe/Ds7FH3LOzh2SCOU1
	pJzOFpEHBe9sCNC3WU1i6poBWGyfrkrcDSm5BRHz+7f1Il6CjuTHR4FVQCdYSib5GdDiug==
X-Received: by 2002:a05:600c:19d0:b0:4bb:7347:d5df with SMTP id 5b1f17b1804b1-4bc0ed48247mr90358925e9.13.1796892072770;
        Thu, 10 Dec 2026 00:41:12 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadaca9sm24040965e9.2.2026.12.10.00.41.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:41:12 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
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
 Alexandre Courbot <acourbot@nvidia.com>, 
 Daniel Almeida <daniel.almeida@collabora.com>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org, 
 linux-pwm@vger.kernel.org, linux-clk@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Maurice Hieronymus <mhi@mailbox.org>
In-Reply-To: <20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com>
References: <20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com>
Subject: Re: [PATCH v7 0/5] Clk improvements
Message-Id: <179689206833.3916230.5467822246621413030.b4-ty@b4>
Date: Thu, 10 Dec 2026 09:41:08 +0100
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=620; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=MjAZ3QUqTWas0uKaYMv/9oO/5KmWv+fNCm9uHpu3gpM=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNlSqcsVy65Xe89trJv0+NzWJYKW3g8Y+ZZMLlzmN7s/6
 9YN7gczO0pZGMS4GGTFFFlquKvF30lqfZk1Xec2zBxWJpAhDFycAjCRvxWMDE33Fn3flGXhPFfh
 7L53NryeXMfqhTQ+3zfdeHOjXpXMdzZGhsn7Ga8wdGqWJs+vXBb59XxWjU11TLWwyO0KUbMyq1V
 F/AA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

Applied to local tree (clk-rust), thanks!

[1/5] rust: clk: use 'kernel vertical style' for imports
      commit: d38f232f0dc16793b1d488dd4685b9aa885e5614
[2/5] rust: clk: replace `OptionalClk` with `Clk::get_optional()`
      commit: 6d35c16abd7a64a1a15d0bd717b7858f076bf186
[3/5] rust: clk: use the type-state pattern
      commit: 7bafe7b3dad6425c81d6f61627105c615dc208f0
[4/5] rust: clk: add guards for scoped prepare and enable
      commit: 0ec8e432ccec5494d6f4b04e5f67e843a9f815b1
[5/5] rust: clk: add `ExclusiveClk`
      commit: e27093f7c6374debc9a282c32d711391166dbfd4

Best regards,
--
Jerome

