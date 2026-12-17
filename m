Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797515995;
	b=4e03rET1vY7Of+uUzWtpHjrrzVBRC7ScP129ktyAa9U6XY8uVwnvqn+qz+dIrF+nkG4b
	 sT3CxYcRZT7wehSKFOFz+P/QzCPdTgJdeeG66iQuUweWCaVALWQ7leSJR7CJ00KXy54S9
	 vvQwF+JwxbGBSfB7Yt4QBpGcTDynofNkUOyLswyKvfWx/SKKvf2YnkVObJ9qSiU8eM9Ma
	 obI6MhglCkogZn+NzNHzJLUnP7dZC0WIlbaMTCRucAq5pLOK3PYMKVMZ3s6BN8gqV5b+t
	 NkHg05W0OWuDdCE+/M3cZm6ZY48Sy4nV6Ba5h0yoWl+t/wTxRnozM3q2YlOBiOpqglw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=elRmtVJ7n0DCeTXSkvkpYcIvygLkQcddtkJr/4qqVKI=;
	b=ROllri/gXRqc+DSJx07kIAVXJLgImO+dIwDTDejRKG7UJojO7iwt6sGShbFy243ShvFH
	 zX2lLe4xvTYFJXbD0nxBYi0Q3OjXu0Ld7SGaEGVzcmE18lyHt1VGamcH7asDwtMD+ZcoO
	 392TiaRTAvXG3su++kPGMeb88g9LDlCPpbH0IRogTfU53oj5nRAmVkQTxOZPTtIhshZt2
	 fYaimx6YEtuGVWv3mjOkdqCeM7nSfzbTkLLeSAgyHPvBRB1ylvna4eP59YeFMM39aXtO0
	 IBvOxUV04MmJW4SdSupYbnIfGMeXWjza8Grj2sBYc//TxLWhVIDdfDKftiK+zKYYezg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WUgTH1GJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3623E606A32D
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 13:59:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3623E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WUgTH1GJ
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5198302d38so137421066b.0
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 05:59:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797515993; cv=none;
        d=google.com; s=arc-20260327;
        b=EDkQRwUC2LoksH5Y/bbnGZyr4wwAsBViA+eW/GvS8K3UjiuX4LF5wZOTqNuElWf415
         ixzBWbZPzNKh3f4I3gXGNK3tcuWkBk2A9RUae05nd7iCh4i/MLxaIJ4AQ1LTFs5z41kE
         0weQK/EsXD5y7d9onuEo553eFFMTy//TlwzA+1YuSEdVrqeWzSou2grm3aIYKlohnCzv
         s0fskv3ZxseKFXOb6yo3/7zujBg0M9imwy1Q7PtSu6U7/JBuZ2ue8nzB+7PxcFaD51nA
         LzSMBQXmdoj/1TZg0NZ3ZDsZdd9BLbt9JNyjMj6dayklHfosjzc0VYHIfz4OfsSRExGw
         3QoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=elRmtVJ7n0DCeTXSkvkpYcIvygLkQcddtkJr/4qqVKI=;
        fh=jykZjMAdgCD4olIp2itvtNg6o/QN67SLShgxKKZNTrI=;
        b=TjHOMalUvuCYV4NAZmfNdSi5SUBm6kZ0JFskaC9ywrkwjqchEupEJEGMKweqUKLWFd
         ojJzOr6cfPZPBEIRUbX1nW4K/ShdtHYsT7Ctj28BOQBdwhdmzkq09CE5+3WlzD1ItfCZ
         BX9SmLbG07/G2WL3rn3v+agPW59iSBsChdXCct0fLfRU5tgRtAV9A/eYj29eU4fsp+s8
         pfELQr5YNJ3Il4pMvlP1kUYXplotX/UOvcjfYv1jL1Y5kSefk0XWX/Q//TZXt44kgTy9
         aRwALvxDeoXRPYqCAWU2UTpBNPaQ23BMVdVRAAtiJJzgmXKm+O4wDs8Ob/ky/GsC1Qay
         Npdw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797515993; x=1798120793; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=elRmtVJ7n0DCeTXSkvkpYcIvygLkQcddtkJr/4qqVKI=;
        b=WUgTH1GJkwjncCyYvdSU793gb4zEIvjcY3Hou3c4kNU/r8SNkbYvM4eooJjfaCZJmP
         eJ47aD10X1fQ38cmj8Hn2fvGUroAehSz0XQXbsZ/UtFpGxkPlv0itvpb5/4Lpf9+q5vP
         VxdeN8L5PTYYQcoS/x3v7NclXDuP9dNOpPtJZ6mX1Fg6/w9Mo9RO+WVk9lzafCiiNi0x
         RkU4zf8zQUi0ImR84N/oSQdAo9Ts3Qnr1+YR6rVm5rj0FRQsSm04D4T1Za1jooT37ZuV
         jQt9nbImF2lpCeY2Adqx+g0EH5p+DhrXph42aBDighU+rlZPFudS+8w28Q13cHEWVym1
         086Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515993; x=1798120793;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=elRmtVJ7n0DCeTXSkvkpYcIvygLkQcddtkJr/4qqVKI=;
        b=arjGKWXURJ1WLe73vHOLP7Svc7/SUO89ltC/b5K3RZ6Q+kNHCj75wfghejMMoO4+uW
         p+3ofWlWQCgUh+qC+pdT4KZ7OC94t8S1i041i/9bdOkfCM9rN3ixne0vPcgBL8VLTQ3f
         JEY7BiBkn3IdrGLNgmIZL2B5PeOIww+Vi3YXwv4pYAjq3+mGj+Zs3cJrW+opq2G1qVhD
         HlVRppySKBRl9hvaafo5nbFcq+l3MAR7kAb8IFxzwVYn9ybHoRnzidUxvFWiHGQ8Qhsn
         rHVMCmmaYFQ8aaZM0X/p+kqezFi0JBcckAkuPQjoMw9uo9CQG7hh5X/aUCRxtLVGfzwX
         Ge/w==
X-Gm-Message-State: AB4q+uHK6IhVV6foAIr9+lpwYy72u5N7SN6qUzxjm/+s9PAWbPKAobv5
	XAgNrN9TSebgBaxW2ZHTi2jTKi1SDVw/cCkQ0xSyyh7QbU0UYyKHZpre4nlHQf5shNOIfprRMd5
	XD5Bd/vIDkeUdMQL/zNaQO0IhlAuhBGA=
X-Gm-Gg: AZFdTZcShYh7sGse5ut+Ys3xYK5UVD1QqXaXONTHaak7WYpLSgGzdedKl/0tOZellmr
	uJdFVqhQbhBwJKrtqTzC/dCw3NuvnAMULsI0XltlxFsmo1aAgHZeKv4SBI0D3OVWIiKnbMkMFhj
	OxIi7rQiJDYZIzflpamQDrqK4mRA44Z7ezdzYbCw5/4vU7rmKIxd8bSFG/fK4Htjx91kmAWGFVK
	6h5JZGzrbx6TS+B5YdaNG7PSjLwoox2/lAUJ1Bktim9Vfzf8aJbeVczkznu6M7ND+byAANKXpkx
	Jw1nQlety/8iNehAadGOrqWrykSL7yWXgCwdOWJDYLufVG9uVAeMhIh++/Vaqwh3i0ZamHoE90Z
	0z3LJHVF3S3s6IFmK9cyUZwWoBRNrPSlYwSg/MHDY3xvJYzPmYkRRsfJ9+zJevwLCZ+kJqVj83a
	KU2zA=
X-Received: by 2002:a17:906:c14a:b0:c55:6b54:5ed8 with SMTP id
 a640c23a62f3a-c56a35a28aemr144243466b.12.1797515993343; Thu, 17 Dec 2026
 05:59:53 -0800 (PST)
Received: from 351440826816 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 07:59:52 -0600
From: German Pacenza <germanp1982@gmail.com>
In-Reply-To: <70034779-ba76-4797-ab19-aa464fed68f0@kernel.org>
References: <CAMkDn1mSpwRn8Aggg-rbDh+Ck8YC72g8LvkuMF5738nJBHurGA@mail.gmail.com>
 <6bf3c23d-b6a3-4932-8cdc-a6956191bb9e@leemhuis.info> <5183fe3d-766f-43b5-aebd-e47b2358b1c1@kernel.org>
 <CAMkDn1m_GAsunRW__EvDL-3nyedviArhc+M-3WP1awi_kuwXWg@mail.gmail.com>
 <56abfef7-b463-4800-97dc-f6f53204206c@kernel.org> <CAMkDn1=U0uMOODsjPz6q9rJUV1ezFtuvaBEpLbAGT2pyHYUNPQ@mail.gmail.com>
 <70034779-ba76-4797-ab19-aa464fed68f0@kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 07:59:52 -0600
X-Gm-Features: Aa3M54rOz1TXaIrAap3vHF28f98h_KHzRTJyBVKdWdurVp1cVyTvEk2d_xBNSds
Message-ID: <CAMkDn1k+QuJqfoym+ySSrx3NzbVSOE_1WZh2RGQEv6XAFrqBYQ@mail.gmail.com>
Subject: Re: [REGRESSION] PipeWire startup delay after d1706f9da9f4
To: Joshua Crofts <crofts@kernel.org>, Thorsten Leemhuis <regressions@leemhuis.info>
Cc: linux-pm@vger.kernel.org, driver-core@lists.linux.dev, 
	regressions@lists.linux.dev, LKML <linux-kernel@vger.kernel.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>
Content-Type: text/plain; charset="UTF-8"

> I've attached a patch that should resolve this issue, can you please test it?
> If all goes well I'll send it to the sound subsystem.

Installed on master, it fixed the issue. Thanks.
