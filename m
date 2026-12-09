Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852275;
	b=Ejx71wk4K9GCkcF1MpgLa1LfzZN80nC//QZFL6Ku6XCWqSgVPYyYgpVZMoXnIfsFqjOe
	 aEvTGh6H1L5zYrv/yg5YCmp52jg2gsQfMlv5LWsq/g4Gz5TLCHpvbJDxZ3+kRMcy7viQk
	 Cg8SUXhN8Nmc7T7j+wpecSkvNhEIvcGezff1t9K03JH7w7itNJd+oRKUpGd1qiQcx5pki
	 iCf7o3kydYDjZ0pVpKZyMNENSoDUnM8JKUz43Vo7UWBx0WKyPIM/CPXzLy3OtgAnJ6Ntf
	 s9HXT0tyKzmeE4nfvQ2BqMdmw8IOtO5pWI3AIyxNOFAJPgEoINbQ7543wHa2NjsF44Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852275;
	h=Received:DKIM-Signature:Received:Content-Type:Mime-Version:Subject:
	 From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer;
	bh=P51vS1u/m4VKokPB/QsOfKrLyeCzp0jBMtARP6U37es=;
	b=sPbrsT4VdEzlyoU0hyJOaKyo2usi2f9PxnyiDT9qeG8NoFcEsHrCqCTIq4Js+EGqS+Bd
	 1k0IbYWHrzn/RiBGDBC1V3bYgOT2715+sdNUhtLK/xhg/XoFs9pHGxxY2Wi6hqOt72F3z
	 4SQ8NFIZI0Mrn5D5dEs/v7YcMFtw7dvXobrtafCL5EQzqz6JVG2OlJv8UkDa80qgG8z0c
	 sF/ZzNRl9dgdnWOE/Sms35Z+868IUC/JdSCskCfhe/ocRdLgF9cBfZxnGOL7lboifKnDK
	 C+VBKpAmCWyB/V8uxCKsNJbaFaA7XEIYH955TFJi+QFYJVWPj1bMOj6gu8gWS+cilWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Tl+/nUld";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB2A606A31D;
	Wed,  9 Dec 2026 21:37:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tl+/nUld
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACDA51F00A15;
	Wed,  9 Dec 2026 21:37:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796852274;
	bh=P51vS1u/m4VKokPB/QsOfKrLyeCzp0jBMtARP6U37es=;
	h=Subject:From:In-Reply-To:Date:Cc:References:To;
	b=Tl+/nUldAm6EGhnQHI/oPCn/66AkzAEnXkjV+0uPAsNZHp/Vn8BeP1m7xLpPMQ3I2
	 OmrkPQvmLnErb6Zo/+xE5+L7aycXKTGbNQA1nLlMPyC8iQSsaURW8HxgqZwc7Vf8ci
	 236gEtwGU3DS3f5ZEpx53MejXCi5LruR7LaP6kfqaID1oh8yu2V7ogJ4tx5YI8SCWK
	 HBdHpspGomwv5WZOt2jgCjjbOqWwfTpRODvL1F82He102lY+Ls0rRhjxP7D/2bwrVk
	 7EGrM2Mk7hjV3D20x6ETbW7m1gn3ghaj+/yG+EHbPAr9zzxPzI+CCBMFiFn57bkSlZ
	 9/1HgLfMVS+rQ==
Received: from smtpclient.apple (localhost [127.0.0.1])
	by Daniels-MacBook-Air-2.local (Postfix) with ESMTP id DAEBF69857B9;
	Wed,  9 Dec 2026 18:37:52 -0300 (-03)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v7 5/5] rust: clk: add `ExclusiveClk`
From: Daniel Almeida <daniel.almeida@kernel.org>
In-Reply-To: <DNGITYM44AOC.13HRWP5CDE3ZP@mailbox.org>
Date: Wed, 9 Dec 2026 18:37:42 -0300
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
 Viresh Kumar <viresh.kumar@linaro.org>,
 Danilo Krummrich <dakr@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>,
 David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Michal Wilczynski <m.wilczynski@samsung.com>,
 Drew Fustini <fustini@kernel.org>,
 Guo Ren <guoren@kernel.org>,
 Fu Wei <wefu@redhat.com>,
 =?utf-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>,
 =?utf-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>,
 Andreas Hindborg <a.hindborg@kernel.org>,
 Trevor Gross <tmgross@umich.edu>,
 Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org,
 linux-riscv@lists.infradead.org,
 linux-pwm@vger.kernel.org,
 linux-clk@vger.kernel.org,
 rust-for-linux@vger.kernel.org,
 Boris Brezillon <boris.brezillon@collabora.com>,
 =?utf-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Content-Transfer-Encoding: quoted-printable
Message-Id: <F2AFFAF9-6183-4A25-85D2-D0278241F016@kernel.org>
References: <20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com>
 <20261209-clk-type-state-v7-5-98ad23e9dc4d@collabora.com>
 <DNGITYM44AOC.13HRWP5CDE3ZP@mailbox.org>
To: Maurice Hieronymus <mhi@mailbox.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)

Jerome,

> On 9 Dec 2026, at 18:31, Maurice Hieronymus <mhi@mailbox.org> wrote:
>=20
> On Wed Dec 9, 2026 at 7:58 PM CET, Daniel Almeida wrote:
>> Based on a patch by Maurice Hieronymus.
>=20
> Sorry, your question on v6 got lost in my inbox. I'm happy with the
> Co-developed-by, so feel free to restore it:
>=20
> Co-developed-by: Maurice Hieronymus <mhi@mailbox.org>
> Signed-off-by: Maurice Hieronymus <mhi@mailbox.org>
>=20
> If it goes in as is, the "Based on a patch by" line is fine with me =
too.
> Thanks for carrying this forward.
>=20
> Best,
> Maurice
>=20

Can you add this on apply? This version came out today, a newer version
would be spam imho.

Let me know.

=E2=80=94 Daniel=
