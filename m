Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797904620;
	b=qDsIAwa6e5E9P1DCL/FyW61m483DtQ34e/qTko60CuL9bhQoVXWutwyzyhiznMBFjD5D
	 1J33tf4wMxSW61XUNwymQk7RUsUwS+2LQXmzXxaIYBFhXP5XUjtIvPpE/ygC+w0KocxFt
	 2xGaZycLt09y2bA66dj0aDa+EApQ93bJmHVjwgeQqiW5fK/nxk1HGPNlab/pgrzpyA0gR
	 qtkE6U3mcE8q4CDfmtCbxv+MLshcKr3I9EQ7Su1zk53mdOTIfElZn6LuCszD9wzitxVdE
	 ryKnedtz01tRf/A07HEJJjfv9xgtfct2UsHr3DWL1y/0+St6qH9Kaoikep8DwdWzWVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=TExJg9KX1Y9xajlEsa6s7iSfNYNR729u2G220swyovY=;
	b=YUj9IflZkQDlfA2PJw9r3wmplTtWUmC6goE+b/YGINAcVYzQ1ujoh8eOOGZ4NLXzLmGk
	 q8j5YA38xa7qU2nfEWCCFuuYLWNDCdUat2C8ToHcAYmfLLwvr4STr6DXAF8NAbEfgTK86
	 HBGfF74Ta83urK3dZQKApZJwFv+Q0gAf0Wb+N234ZERzVQIpV7e1eK9+WGeigYVPmWFa1
	 t6qscEsG95e7cd5LcJ+O4R5RjRxu9r67Fz6xWGRHrXe/WD6mTrk8VSWLKPOAR/kKKD7Li
	 fmwVl3csCgCg4RGRWtDe6VTyYSDF1mKxdBmGFD3bjd5jEiACVeSRPdcYU6gi9BDhWVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lMUO/k27";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B51606A33A
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 01:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50B51606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lMUO/k27
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3bca49451cdso3151031fa.0
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 17:57:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797904618; cv=none;
        d=google.com; s=arc-20260327;
        b=dFMqqFqp/JicNMZx8Ui3YINXLv5qHsYBoDWY06u+YtzQG7UZ2MhZSGyHih9aMaucQJ
         tKesbplRHNDcDnrSwvTP2nlzhhaoCTq/bma2QndPsGgIdbZR4DbLdD16Qh1fE1cb2SPq
         H6EiHrYezhUp03QjW/AQfE2VGJqAyR8kGTVbXGLMBz9gghl22dirAbGg+HeAXyAWz/tM
         N1eF4MJmf1eEyxFT6H0T+xgO2/I5xgFb3sc4doiZpVzmFbyukXYDCHw1TkaHPtHAbsIC
         vvaXmNd5rl0VF873hkdU2bampyh/pROCBTAg+OOzQFDgoXBqLiWYo7BFpB74Vc/zSY/Y
         xFrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=TExJg9KX1Y9xajlEsa6s7iSfNYNR729u2G220swyovY=;
        fh=4hXPqVGqnIKjG5K6NHlom4pQ2AtF+eqzzQB/RwgUHMw=;
        b=B81svC3iGG4MHTYr3LyqS3aw6y+Vw7DxeQ04CvtQ2fkGbYefiZG/X5GZSeq+i3Rwpp
         rxMCf2Jp1vPfxScMnnPDG8DTK+3UZ2G+YDhRCzMTMnD4ab1zC9JfGfQi6YGTMcIeweFh
         RdiQfphsVefUZVXFpY23mMbstqytk9aIFFiBjgLRC0xUS2PHiMJfOSlCVxGtsDgUJSsf
         jd2g2D2vzFXPNC40KBC8NPHu4PHaVsp0y3SiAo3ikpPEEb1RJfq0jkfe1GBLTR3NM4SR
         4Eiku1hHGcGNVTs8j4rG3AexBmBvzUklCQF5rjpAqx9F3Wsa8L2N4F0MJQ8VhZwyzIzf
         GudQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904618; x=1798509418; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TExJg9KX1Y9xajlEsa6s7iSfNYNR729u2G220swyovY=;
        b=lMUO/k277H64/FleblYqpNtBDBphnFiDl4yx0cizs7qRDmCtcXuoClNKOiMT03qXlj
         mSV4xCdtUnamyC4+HnhsIyszfHNioD9Lx/oLBA/VNsBTK6saVYT398/llzbxf6R+5Z+6
         xNds6TZxJi9eKZIOEYnHZWpfqo5BhwVT7NzAg8d9aTj/7Ycqt7C8cUG1Cd0E9Ia6JSRE
         EeDip1zIo02POhm9OnoMlgziK8B/Dgl4nz5dEdtjr1xJnNjzdSoyx9qKLZtYd4a90gYW
         7XQ1aToRU4DmCFl0hozmjk75wRVxN5okjHlC+eiANyiNNFLUAQwwA2y96ZSBIFDA4IhA
         UgPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904618; x=1798509418;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TExJg9KX1Y9xajlEsa6s7iSfNYNR729u2G220swyovY=;
        b=pHTDbgCZjVBCr/L2qOEBeEcHMg1I0UDg2J1DKPn3YC4HI0Q/cLZrfwNKitRAv2hKTl
         fDROe99y98V71k3QoZMUeoULNl+CTjC4IVlNizqDrPhgo0iJvOoOcrs1Iutx90qKWrCV
         wyTpLRU3VK6aiVuPaxz+jx3vSd02uu/ioFJXTOVtGU4V6wQTHGNxxJXUMVl4mfvR+IHe
         OlDVd0hzW2mJNwqWoc0I2/2O0tX2kBqrpMrs7uePG31QJ5ivUYHs21Mhf1ZpBdr7thMP
         tLqm9WqnWDtxcH82DZYIL1bGCR6KvuYD3L/hiAfPCIEiF0QrTCV1nFKu9yojlHmF1rRs
         lIlA==
X-Gm-Message-State: AB4q+uGLiNRuquEeYHzvwvcAl/QAdMWtdEAeGBYYnEsDTP11LuFLnpSa
	wtE/2Op8+rbd7lqJ302UnmJJSS0ms4louJXQy7pQGZi4D342BoBwi9OdmUcSMUjpttqTuOSlqFu
	+A+0A8Wu9uwhqi19lgD33ruEH3QdM6/Y=
X-Gm-Gg: AZFdTZeOHEhOAb/mSqHOCKvTJIu6RXOlniXKRG2m0GyVEd2FyIKdKlzmMbPbO5cnykt
	pBQjc04SYwI1SZ7yoxfLNQcWl5+zUQrG2L7iAmZ/z1phxxqXOcTBZiqIS1qwR5BtIt2FlBjRF06
	3ic2edIaKkTmktuHyi5zJGlLVwUheNzk5+VtQDnE8voiQCt+mgXS5cfZdC/9wxh/YBpDAFwf/rT
	EdNteyDFYnw9luYHs+ir3THdTfOz/Me5umTWxMyr3SJUemQ/hCDnxy3A1Upv0yICg/lBywIug21
	MloJD7JHQtDPBbY9+girLhbWsUP2UZHl94iWQzLG6tHIRAeggB4Fo+L8VPI4tXPs2CV+LVYi/9u
	XIMQJXFvzUHNwe81MJwtHkRXpZskQIa7bsssy4sTORW8mQn7wJi+73/gfPrZlLQYXW/qQf9RONZ
	CCVW0DbjUIV5J92TZhdXfcRIuXOF3SQdTN8p1R
X-Received: by 2002:a05:651c:1613:b0:3c0:dd7f:8a0c with SMTP id
 38308e7fff4ca-3c254e04dcdmr1388491fa.10.1797904618150; Mon, 21 Dec 2026
 17:56:58 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
Date: Mon, 21 Dec 2026 20:56:47 -0500
X-Gm-Features: Aa3M54oYGvFjuQ3lpcBs6l63NuHtoV1Qwgc7H4q2eMLRPoBKKWT02pY6fT8PMkM
Message-ID: <CAESH5oc_rVt6LBOiY1-C-06B2=h54zVCX7KP1-mSeWGD=a91QQ@mail.gmail.com>
Subject: [BUG] rust: opp: duplicate OPP insertion can cause a use-after-free
To: nm@ti.com, Stephen Boyd <sboyd@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, vireshk@kernel.org
Cc: linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

The Rust OPP abstraction assumes that a successful call to
dev_pm_opp_add_dynamic() creates a new OPP.

However, dev_pm_opp_add_dynamic() also returns success for an
identical, already available OPP without acquiring an additional
reference to it.

Consequently, Data::add_opp() can create multiple owning tokens
for the same OPP. Dropping these tokens can prematurely free
the OPP while an ARef<OPP> still exists.

On 7.1.0-rc4 (287afdc7671a), I reproduced a KASAN slab-use-after-free
through safe Rust using the following sequence on a PCI device
with no existing OPP table:

    let freq = Hertz(1_000_000);
    let volt = MicroVolt(1_000_000);

    let first = Data::new(freq, volt, 0, false).add_opp(dev)?;
    let second = Data::new(freq, volt, 0, false).add_opp(dev)?;

    let table = Table::from_dev(dev)?;
    let opp = table.opp_from_freq(
        freq, Some(true), None, SearchType::Exact
    )?;

    drop(first);
    drop(second);

    pr_info!("Frequency: {:?}\n", opp.freq(None));

KASAN reports:
    BUG: KASAN: slab-use-after-free in dev_pm_opp_get_freq_indexed
    Read of size 8

Dropping the remaining ARef<OPP> also triggers a reference count
underflow warning.

I wanted to report this finding, although I have not yet identified
an appropriate fix.

Best,
Georgios
