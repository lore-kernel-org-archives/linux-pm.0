Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.214.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797362173;
	b=hi0FQZLju3jGi8vTR48A0hv6Y2Gqs39HZmcO7Ft6XpWYBPsw68UuEa47uPOlVBang8j+
	 L0QyIk5sqk3sjEOCDyTtLsl4G4b1twPIDm5gT9cQIGrw+4Q/88Xt9/sQHZ1NEFl3c1bRf
	 btsomqIi7X0jDNXiU53Wg9qr4A2iVtJGqT/GSPlXeOz2cwTxqT16hEKMUEb4MFThv1D95
	 n+4vl0m1Lx3xgIaj9Tncb6JYoqxipFj35MwD50HH7XQppydO9fXcYYrw/+g+6C8elgUCy
	 z4BZME5NEbZKqX4oVNviHezcfxUAKy8J4Ll99u4PZ6LjJWmIvy7NreQc8U0tUbUsDlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lvtEa4RQdmlMR0swv4UC0rnquqH5VSMCyHysuU6RMog=;
	b=doK2b+T/HCKL8fvXA0BK0f0YDejZE7xt0hG9WlHzv3jzq0jUhhjRPx5fn5LqNm0wR7yE
	 5ZIIED5TEz84zCt8oCTwNNa9z6yoVAtD9pMBnyUFN7d1gcxWO5PSJ1B9RENpnjSQnLr5I
	 Tx1MBgVzo9Hl21nyk/bSFs8dXrOKzLH951jgkvCeFku8C8Rxu5Ol0Gls4OAE5/G08F2Vc
	 BLDZ30rG6tPtvCz6maTdsOCFZoYwHiJ60b/O8e9qGWniKura8TwIIZGlIedt2RG99mWcJ
	 2L6REmrKeucKs718hKpuHHdBqPP5/NP6qN0rdLvHOZI6wDeafk3ae4aBBRmVHz9c1nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PX5h/YgK";
	arc=fail smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F6B0606A31F
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 19:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F6B0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PX5h/YgK
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f03f3631b2so6535255ad.2
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 11:16:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797362173; cv=none;
        d=google.com; s=arc-20260327;
        b=jz6cWIcAbzRBtPa8IjauQ8EPm3PcvoaInZbM9rGTdMBkYFgUhmPuTbzXWwGfag8ayF
         +az0u7XJjZvmWIJ4cNU62HOkipYfrnRf1oKs+IoAh7GdK/BAclupzHuGt9yWAubR3ioS
         kwsK2pIh65O1Uf9jhsqrF3cb2IO8Ps1vFabRu1EJ/+0MY9fgNZ5bfnJrvKkw7ycfaWjj
         aLwo5hbYzG2d0bUyroV4bzjAO/n2spoEkjfCrF5deFUoSS7aXrTO/iLp8wCT/e8Kh2Tx
         2TV8Kughjx04uha11AZbp/PEOzJJst4G8kZ+OORUSaQHO1toZKV5s5TI041aqT+F1PC7
         HA0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lvtEa4RQdmlMR0swv4UC0rnquqH5VSMCyHysuU6RMog=;
        fh=cnPkvU154dSgEHaAEIiSCITXIL+pz3MbixS7eX/o98E=;
        b=KXKKjHn6VsgKipWCQaGyfm6YSSlS/49CxW1Z/g+yMYggP+KDa0iG5ZDpfEdgZjskyc
         kjzl7k+CcgdInYVYzyMjuQJSk7ENzGtdVO7DBiNdQxgVJGxcrdT/0ODCC66NaMtv/Z4l
         ZMwsC4qB7mtjlECnFcRsgTWrFIBntvrueoaqnNERDfQAh3xdpSSSEVrzqZPOdN3V0Q+O
         rstg+mLqavy86r6sEMzHZqWA2iM2wSzl7dsXIF3GofY5luvpBXIoV18YXE/aXJvlnmNi
         yUdBm0R8Ik28HrKxuGBjB7eyDzKB/oXRVfr0xcdYr9xC/ZbR7lr3jSSqj+6+XbD4NvW5
         hrtg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797362173; x=1797966973; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lvtEa4RQdmlMR0swv4UC0rnquqH5VSMCyHysuU6RMog=;
        b=PX5h/YgKAmAkm5Q6zR7Pp4nczH+6pfEAWQouGLCovty/qkgSbblWLdlCOLKNZ5h5Lx
         BFSfvhGTtXQ6OVmLLE98rzJKTMjJ0ELx699qJsi3FW8s8C9EAM5BVc3UAv4ZtNLddrqD
         1wFRWUQGpecA2uO7Zukow4lCZpiCLQ6cJ3qcNdhQpZzZGobs3vCeNgtHTYIDeykdp2Bn
         fo5E2+P2tsw8A7Hrlbs5AtRS/kVEugMjHDk5HyQ27QCciWlUitcMeqDgNFOJ9A1y0zjW
         tl/dglqrv24I/y9Ifx5qycU2orI+1Wxwm6RiMYb2TmWQ4PPjr0zA9hBH5/cCIjOKDcSs
         WUQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797362173; x=1797966973;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lvtEa4RQdmlMR0swv4UC0rnquqH5VSMCyHysuU6RMog=;
        b=KLwsuAL7jc5Q6UEiPKlGn8dfiZ+64pORC2+AoSP2lyDBXuAUwe6msBhug94e6m1JbQ
         bsYIAm31DwhXKeNSqF0fJLypN1GQ/MltGmi2WAj+I5mbwMOHP6M/viBVSnE0JxQ0fm1q
         H9zI6tYS7y1wEEtXQRSqkSyx/PyKc4K8fKmSqwIYWyexiTvCDkbs/Q5h2mupEkHDtuOB
         og0tvoGxmJxhB7bkr0OEFOsL1JmgNmSOr7lgO+1D+9l/cfzN0LWKl6MPuZQ0OIlw+P1/
         UYWNdhU4Ry4USZeVPR/5726hrbEiRjNy/LnewB3emPNYPG01PQhm1d2UT6vMm2MEzc3E
         kAYw==
X-Forwarded-Encrypted: i=1; AL+hErGLEtdmdoCFhd1NKG0QQWfBoQCzuXrU5Yrg443v8N7SMUSyY74jGi1MKNDI/lgoAndXUYHoHeJCfA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEwq3b2f7AZTcYCHzTOzk2PsaQmfJaie1JHnJket9rSp3qTc7sx
	UmFLB9h9LrthuH2BYedmBEj5366COQxDUqOfYKObHHjUURKc3K/W00KYj6uNhm+lOxw/2HLMBiU
	jnn295Z/E2Dzr2z6VOkNrFRiGtMSkzBg=
X-Gm-Gg: AZFdTZeGbtMbQGEiTOTlrWuHtU/cmBGyhTwhGjmdxE9QqZbQh8B+YAgCGGzRUyoZtR/
	2ASRMKuB7MRRztzqBUrPDhutkTDYGwiBnYXs3i7MeOru+VNWa7wb205xM5pWRk5z5DWy4CZ/bCA
	U8Qpf/SChbI5ACd7qNj6EczKNce7zRRKhySPbdgb0241yjQb1PRTEEwOzO1JKdERcaeCuiosCUG
	7VhAn20WE+hnLpPhTflEBWS/s93RFxDDRg7FRgzgvM6OONvOcaEd7Jsch2dFidmXFZAXfa4Kydi
	ReYgxkHyoVRHZLT9hBKrhxd6kgbvK+Jrfzc9oAUhSlm2LBIKoZpI2Kx1PWZFmwDl41/2b+UXwAy
	VsEgPm5XuAklyTsJUoKTTPDLH6GRMElQz/EOIxNn+F0N0aGw1/aFbAtBo4MvZ4YHJ3yEqow==
X-Received: by 2002:a17:902:d509:b0:2f4:9806:6213 with SMTP id
 d9443c01a7336-2f51f1b1afamr2529995ad.8.1797362172347; Tue, 15 Dec 2026
 11:16:12 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <f8889b684bd17ba939427d1b83861850@gmail.com> <010601a278d390c4-9e9da017-daf3-44da-b113-6dd26814334e-000000@ap-northeast-1.amazonses.com>
In-Reply-To: <010601a278d390c4-9e9da017-daf3-44da-b113-6dd26814334e-000000@ap-northeast-1.amazonses.com>
From: Curcble Forceps <mqf080@gmail.com>
Date: Tue, 15 Dec 2026 20:16:00 +0100
X-Gm-Features: Aa3M54p5wABGfIZ9nLsrEvHpamotUCccDRgFyjYRBFrCklrmd_ETTSmjrLu1kiw
Message-ID: <CAP2PDzOKxjVfLKfd=kePqLqwyoscESvLrCvb6Dow4oBC2u=WCQ@mail.gmail.com>
Subject: Re: [BUG] MECHREVO Yilong15Pro (GM5HG7A): keyboard dead after s2idle
To: Tom Song <cucumber@salad.best>
Cc: platform-driver-x86@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-pm@vger.kernel.org, Shyam-sundar.S-k@amd.com, mario.limonciello@amd.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Tom,

Thanks for the follow-up and for pointing me to amd_pmc.delay_suspend=3D1.

I tested it on my machine (MECHREVO Yilong15Pro Series GM5HG7A, kernel
7.3.8-arch1-1, BIOS N.1.09MRO19) and it resolves the dead keyboard issue
here as well:

1. Runtime test (writing 1 to /sys/module/amd_pmc/parameters/delay_suspend)=
:
   6/6 consecutive s2idle cycles resumed with a working keyboard and zero
   atkbd errors (previously ~60% of resumes failed).

2. Clean cmdline + cold EC reset (power-off, all i8042.* and atkbd.*
   parameters removed, booting with amd_pmc.delay_suspend=3D1 alone):
   4/4 consecutive s2idle cycles resumed with a working keyboard
   immediately and zero `Failed to enable keyboard` messages.

Like on your N.1.10MRO28 BIOS, `atkbd serio0: Failed to deactivate
keyboard on isa0060/serio0` still appears occasionally (3 of the 4
cold-boot cycles), and I also saw one `Spurious ACK on isa0060/serio0`
on one cycle, but neither affected keyboard input.

Here is the full line logged by amd_pmc for platform-driver-x86
reference:

  amd_pmc AMDI0009:00: Delaying suspend by 2.5s because
delay_suspend=3D1. If this solves problems on your machine, please
report this whole line to: platform-driver-x86@vger.kernel.org so it
can be automatically detected as affected in the future. System
Vendor: "MECHREVO" Product Name: "Yilong15Pro Series GM5HG7A" Product
Family: "HPT" Board Vendor: "MECHREVO" Board Name: "GM5HG7A"

That confirms `need_suspend_delay` in `amd_pmc` works across both
N.1.09MRO19 and N.1.10MRO28 for this DMI.

Best regards,
Qingfei Meng


Tom Song <cucumber@salad.best> =E4=BA=8E2026=E5=B9=B412=E6=9C=8815=E6=97=A5=
=E5=91=A8=E4=BA=8C 09:31=E5=86=99=E9=81=93=EF=BC=9A
>
> On 12/11/26 03:16, mqf080@gmail.com wrote:
> > Summary
> > -------
> > On the MECHREVO Yilong15Pro Series (GM5HG7A), the internal PS/2 keyboar=
d
> > is dead after roughly 60% of s2idle resumes (10 of the 16 complete
> > cycles in the retained journal).
> >
> > [...]
>
> Hi Qingfei,
>
> I have the same laptop (MECHREVO Yilong15Pro Series GM5HG7A, running
> Fedora Kinoite with kernel 7.3.8 and BIOS N.1.10MRO28) and ran into
> the exact same dead keyboard issue after s2idle resume.
>
> When testing on my machine after cold EC power resets (and waking via
> lid or an external device):
> - Trying i8042 quirks (reset/nomux/nopnp/noloop) did not stop the
>   `atkbd serio0: Failed to deactivate/enable keyboard on isa0060/serio0`
>   and `Spurious ACK` errors in dmesg.
> - Booting with `amd_pmc.delay_suspend=3D1` alone (with all i8042.*
>   parameters removed) completely eliminated the unresponsive keyboard,
>   `Failed to enable keyboard`, and `Spurious ACK` on resume, leaving
>   only occasional `Failed to deactivate keyboard` messages without
>   affecting input. It has also been working smoothly in daily use
>   since then.
>
> Could you check if booting with `amd_pmc.delay_suspend=3D1` (or writing
> `1` to /sys/module/amd_pmc/parameters/delay_suspend) also resolves the
> issue on your N.1.09MRO19 BIOS?
>
> For reference on the platform-driver-x86 / amd_pmc side, the DMI
> fields reported on this machine are:
>   System Vendor: "MECHREVO"
>   Product Name: "Yilong15Pro Series GM5HG7A"
>   Product Family: "HPT"
>   Board Vendor: "MECHREVO"
>   Board Name: "GM5HG7A"
>
> (I also posted these findings when withdrawing an earlier i8042 quirk
> patch on linux-input [1].)
>
> [1]
> https://lore.kernel.org/all/010601a2773fcdc0-9c9ad012-019f-4aa3-a163-bf65=
5c4ce612-000000@ap-northeast-1.amazonses.com/
>
> Best regards,
> Tom
