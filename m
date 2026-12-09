Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851892;
	b=IrThseJcx9J5FEEtdzSH4RuH7PQaZzWDSUwseqd9qkLuY7qaFD8wAf5S7Eimk1fhfA4L
	 mHSd0rTv0cmrbCk4AIjTG321L4JaOcwua+Z0OQJwbHO19Ew2KEGL5g66EBR+XrNTyG4qS
	 NHtScUu1KQ81tpVpx84XTc68uIz2qpsZzUJjDopdTHrSKrCKlzL8vb8TthcA8L52O2S4I
	 UvsdiIHFOk37DJqGBfYu/qyzQIh6719m9zo9od/0SOKFTrCBKYYZNQEudE3cMd0rG++bG
	 bZkUgEjJ5Iy8qDEdeuDmoaQX5P675FaxXTZf3Ejy8BihThSBywnNTCwZ8+9QYkBXhrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851892;
	h=DMARC-Filter:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-MBO-RS-ID:X-MBO-RS-META;
	bh=BqSYRs2f5VRXMpg2qRxJlvbydcpasncl2tpAsLuInbA=;
	b=lQ/FAtUegzi4vhwam54EJt3qoz5G20RBN16tb5iaCieYxuwkC+KrCMMeSvOD1QIUxA6P
	 ck7mmIPaTBWd372Vs8t1DUkzpFJMZAkK6bMZ4YAbmvtlHFYANcJzyFEIk34zdZZt1why7
	 h71tTk5ecyLdpMRNpNZn0TtXUEdTFJOn4gepJyrURtNhyaMQ8zK2TR4yZ1DmhlvgS7BMz
	 aqUXzXdavnkDTHxdmrObBBWhubNXIkPnna51jXILKCRCENoLbOVsfWac6FYa0HKIGRCmQ
	 5zmowhwpRByMvBLMwC5G2T3gFlGzqkmuye/wZEk5v9y9CKKgdAND2HBlD8UseDu/kDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=kGBZ3uBx;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E1F606A31A;
	Wed,  9 Dec 2026 21:31:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2E1F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=kGBZ3uBx
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jl8Cz0gMBzKmk7;
	Wed, 09 Dec 2026 22:31:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796851887;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BqSYRs2f5VRXMpg2qRxJlvbydcpasncl2tpAsLuInbA=;
	b=kGBZ3uBxMRjlluvlUIG7KgGQ1P/B277mMA/L/c6iw9WX7csiiQShkcHNg+JwY4Q9pHQhcr
	0cAem4ybIcVxFn5DDloHJVOufUI+yPq7+hItdwgL1qRzQz3N/hIDKzU/gfyhjjlSaca5RZ
	/Jg6Ypkz6S7EVgbAvpAz8Ld6QjAesn51TSTqxWcdQ1vsYfEEaqos52Y87Ip0lQJkeidyJK
	MV4M911ojE+Rs8gB6pd1SDoDQ9G1uckfm6iBMiPPZ/rvs6ujDc19aS7/utqTZpVsXDCrMY
	H09SP4jUU3SKPrQmpftB/Zg4DIUMogl0wEWM5hibGWf9mDBxqhEzpPtFb5Xqzw==
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 22:31:21 +0100
Message-Id: <DNGITYM44AOC.13HRWP5CDE3ZP@mailbox.org>
Cc: <linux-pm@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <dri-devel@lists.freedesktop.org>, <linux-riscv@lists.infradead.org>,
 <linux-pwm@vger.kernel.org>, <linux-clk@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, "Boris Brezillon"
 <boris.brezillon@collabora.com>, =?utf-8?q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>, "Maurice Hieronymus" <mhi@mailbox.org>
Subject: Re: [PATCH v7 5/5] rust: clk: add `ExclusiveClk`
From: "Maurice Hieronymus" <mhi@mailbox.org>
To: "Daniel Almeida" <daniel.almeida@collabora.com>, "Rafael J. Wysocki"
 <rafael@kernel.org>, "Viresh Kumar" <viresh.kumar@linaro.org>, "Danilo
 Krummrich" <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David
 Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Michal
 Wilczynski" <m.wilczynski@samsung.com>, "Drew Fustini"
 <fustini@kernel.org>, "Guo Ren" <guoren@kernel.org>, "Fu Wei"
 <wefu@redhat.com>, =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
 "Stephen Boyd" <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>, "Miguel Ojeda"
 <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo"
 <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 "Tamir Duberstein" <tamird@kernel.org>, "Alexandre Courbot"
 <acourbot@nvidia.com>
X-Mailer: aerc 0.22.0
References: <20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com>
 <20261209-clk-type-state-v7-5-98ad23e9dc4d@collabora.com>
In-Reply-To: <20261209-clk-type-state-v7-5-98ad23e9dc4d@collabora.com>
X-MBO-RS-ID: 7e2778fc09fc7b3429c
X-MBO-RS-META: 4hbewites4sgoqop1kckpp4rxz4zfqop

On Wed Dec 9, 2026 at 7:58 PM CET, Daniel Almeida wrote:
> Based on a patch by Maurice Hieronymus.

Sorry, your question on v6 got lost in my inbox. I'm happy with the
Co-developed-by, so feel free to restore it:

Co-developed-by: Maurice Hieronymus <mhi@mailbox.org>
Signed-off-by: Maurice Hieronymus <mhi@mailbox.org>

If it goes in as is, the "Based on a patch by" line is fine with me too.
Thanks for carrying this forward.

Best,
Maurice
