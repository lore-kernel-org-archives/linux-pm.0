Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797511220;
	b=Par/w1S4pR/iFPqElvXYLvP7uBXcWjSsxJzry1VIicFXKQnJccAOpQT/yrcCX5tNxwnz
	 vTKgVswsRSpfidhxpbvGotxwp5qlXY5x1mVPyxwS5xdD/FmiHHWjs5AFtBjPERbdO91C6
	 K8qD7HfUdSrPwmB5kcD10Be9frGQZndobt/+bVXMXrWlRmz6yKzeB/vHciAAso0UDcgWS
	 kJLsQrTWZGrAxVpd+/tACbGBcgorRyuOXYiI9Kg6vfm59VGt2bk/aq1MwuLv2KWh1wdY0
	 WDqR4PbyOJnsNqZIxIisouOYezNgq9vqgoSBjzR3ljGIc3x1bWa/hKfo6+idXY9ah1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=v5iRuzlO408Xh7l/OnvEjSSir9IoZt73XeOHcoZrjYU=;
	b=zgae+9i4Gc1CpOQFrjFpPLgnZ8JFo15ktU5ZxcmdkfR/9klA2fSMpLZLTnxVh7PNqeDk
	 fC/AVKgcV2VYjlY2pLD6A7c1djXEwoq8rddyl7DhcPjLwGluYy2avQ+hXCT2gytNfZjfJ
	 31I1ZpZzDVHNcRpvKC/c2F3e7URQ2uVQZjW+PoGrHfHNt4sCELPfbf1TqEiy5IfhvjEIn
	 2nVkCiEn/ATRhOKd8dAw5jmFRo5KANIXcYw7Ax+Q1suiE4PCLPw6B34as10205j78vKu9
	 +Aaf2nmIb2p9fppnJ+16mxTNC/PUkHQ8PHLzRKcyIhP71wgffCTpNZ3AZ6Qzv/WCZCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m2pQ9UBA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0AF3606A329
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 12:40:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0AF3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m2pQ9UBA
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso853169a12.1
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 04:40:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797511218; cv=none;
        d=google.com; s=arc-20260327;
        b=sn0aTPiZM2OmLIQpPYfLy4NWzPH02l93Mv5FsrY4jkCcjzq8M+kRoMMVq7+qe1q8Im
         8ep4uMePJfH5ok5hoVo/Lzf0t23jH3CPWCTeSodMzwtOm8dsvGjy/LaXazn82wJpD1RO
         XzE0cEAs5G0Tk4O3k8dRou5I0kNmVlCx4Ni67TWAQu7o/C+pcgWDWFvXOrXFj9Otgbk6
         OaRE/1+0QScoKVZMNTFtNfVnaOmJcOXGPAVsCBDbUzXF0Sm4YYjucRWSf9LEtf1D64JI
         F0Kdy1DSggrpIZ9Pdk8ckgVCTA+XxnYIq9xND98q4guox1bhmomyxsZUo1JMVggX3CSt
         ht+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=v5iRuzlO408Xh7l/OnvEjSSir9IoZt73XeOHcoZrjYU=;
        fh=jykZjMAdgCD4olIp2itvtNg6o/QN67SLShgxKKZNTrI=;
        b=Oft/GAk6DHC8P3198UzBQv6GeobPE1p3dfttU3fcT8iW13agfWFVCRtUfWoRHjCyi9
         VPJCGcXLyaBVg4Cyi+GHRSMW0HG2Zri2O3K8lEDck131LInhcFVOayHVAZ56VbWhKYS5
         k7f4qC3k6fwJ8rFuA309CKhuNn+jbh6FulyUo3whJfEMb/n6yyOf5QwdSzlPhlSuI6nT
         0kDx9DQXOVg2VW23gxHMRmnBIJ+Tebz7pciqCwR95NPHfuMra6bpC/Wrb2+Wxu9hi/vv
         XeiLQ6M9HaN5aW6/xQbBk+47RC/vLAwD04lnUDWo8zEhbFGpuvM08A2GsWl/tOkSmq7s
         TvEA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511218; x=1798116018; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v5iRuzlO408Xh7l/OnvEjSSir9IoZt73XeOHcoZrjYU=;
        b=m2pQ9UBAJnPGdYlfFXafeiv5U6XUR6mczpehekOY0NYqnwkH7gqzXhQ5pLYAFEceDG
         Rkql1G8kqPueGpHZpGFIJgyzeXfKlixA65t+kBGriJcQQ10z3jWllTedd4LNY5FTah9T
         YeB0dimmY8Hn+sMiwEOjvJQmuna5V/zt+rGlOP/4WyovvAzIEtzUDbeaXDWUUgXF6olg
         E2Njwg8gZH1+7BgwJjk6Xbp+9Z9Gs3tBtNZ+tTVVIpyUe6KUO0NsADHI+ELEn+gs6T8D
         pco+4K9iMK7McZ+JjqsBfB3Bcyh4RDuaGrUtACEzZFvzlh+ChFvNbKhwHIjWKmM9ssxL
         PHpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511218; x=1798116018;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v5iRuzlO408Xh7l/OnvEjSSir9IoZt73XeOHcoZrjYU=;
        b=bsGcl5vVVlBYHRtW//WdRfJWGnK2Sj5lFaAdmvpRYxEbkxzF5nTtIp19fgj6OCch5L
         eJS3unF+VEmdPAEGm8fSSlwXPsFzopDGmz9q5C1kG2m81juRFsbLxmkVlZzr/TDTqO2e
         UOHw349bx+CKcRe9g9YlTe2K4Ylctpzyqo1G8zNPVi3A/rNtQnF0HTVyGQnmzLfv+0+S
         ynl2RpTlwIfFX3f81jYBBdG2r2oCIvOhOEYkFzEfhPkZehRx5mDV4uFDwY1jwp8kpM/K
         qU6vqKh5W5eyl9Dpnu6YW7K9/Xj6m1KNpKjcQlnZ9Vt0eKwn4B/VwzwelXPw21HeMQjE
         2Ebw==
X-Gm-Message-State: AB4q+uGITingD6E5OD8A56r/90By6C75RxAOg0cRzQVlhawyC738jrFS
	YGxa4pF3FeykvZEt5zieigAGkNnPhe3XEnC04UOjJVgMXkujDbuz/CiFRcSlIfgMdQQkVDE8El9
	nuNK5TTD8m1UxP8bw14F+vUKyryoXQcA=
X-Gm-Gg: AZFdTZfOyoBOSfSVYVpWIE/n8JrN6hZTPTjjBkDEzMa1JMs552pWAO45MJsICilZKZ1
	mNBrzpKqVRpKaLWH2P2jcLdlyKXUSbtLOOI7qiCkSlKwO6trduPDuPvkz+H1yXA9T5+cpAn6aUv
	BgMIsMlEV2sLyw1POYI1yBl5Tob2dzmxUYTV9UFLq3YuXbexoBX+m8DmrUJuPy+I8Ixz+Bg8vtn
	uqXqmEKwYIDrg3UTJ1Teur/4B2oWd/9yng99f4rjuvbQ8li6UOo+pdh6On1jb6LK3NPeEcyeOX7
	xtJGEwtaMJY6PoKUWjVoBfh+sglPPkTSJjhqnLQ7Ctm9UuorPKfHAwiaD02XcNt+3IIUWp+tDCz
	RNU2BRVdwa6F2nbnzq9GGToBkIJd6hjum+8/jJGpTtn2SuY+DrVjm2h3Bww==
X-Received: by 2002:a17:907:3f9a:b0:c52:5860:b90a with SMTP id
 a640c23a62f3a-c56a379be25mr132341066b.49.1797511218088; Thu, 17 Dec 2026
 04:40:18 -0800 (PST)
Received: from 351440826816 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 06:40:17 -0600
From: German Pacenza <germanp1982@gmail.com>
In-Reply-To: <56abfef7-b463-4800-97dc-f6f53204206c@kernel.org>
References: <CAMkDn1mSpwRn8Aggg-rbDh+Ck8YC72g8LvkuMF5738nJBHurGA@mail.gmail.com>
 <6bf3c23d-b6a3-4932-8cdc-a6956191bb9e@leemhuis.info> <5183fe3d-766f-43b5-aebd-e47b2358b1c1@kernel.org>
 <CAMkDn1m_GAsunRW__EvDL-3nyedviArhc+M-3WP1awi_kuwXWg@mail.gmail.com> <56abfef7-b463-4800-97dc-f6f53204206c@kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 06:40:17 -0600
X-Gm-Features: Aa3M54qW2fgStibbAOURmQBGq-cfrvhLTROHl7wAJuKR_zyTFe2FikxCpphDW3Y
Message-ID: <CAMkDn1=U0uMOODsjPz6q9rJUV1ezFtuvaBEpLbAGT2pyHYUNPQ@mail.gmail.com>
Subject: Re: [REGRESSION] PipeWire startup delay after d1706f9da9f4
To: Joshua Crofts <crofts@kernel.org>, Thorsten Leemhuis <regressions@leemhuis.info>
Cc: linux-pm@vger.kernel.org, driver-core@lists.linux.dev, 
	regressions@lists.linux.dev, LKML <linux-kernel@vger.kernel.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>
Content-Type: text/plain; charset="UTF-8"

> Hi German, sorry for the late reply.
>
> Thanks for this. One last check - could you run the following commands on the bad kernel
> and the reverted kernel?
>
> grep . /sys/bus/hdaudio/devices/*/power/control /sys/bus/hdaudio/devices/*/power/autosuspend_delay_ms
> dmesg | grep -iE 'hda|snd|reconfig'
> cat /sys/module/snd_hda_intel/parameters/power_save
>
> Thanks!

Sure:

------------------------------------------------------------------------------------------------
GOOD 7.3.9 (from manjaro)

$ grep . /sys/bus/hdaudio/devices/*/power/control
/sys/bus/hdaudio/devices/*/power/autosuspend_delay_ms
/sys/bus/hdaudio/devices/hdaudioC0D0/power/control:auto
/sys/bus/hdaudio/devices/hdaudioC0D0/power/autosuspend_delay_ms:10000

$ sudo dmesg | grep -iE 'hda|snd|reconfig'
[    3.178226] snd_hda_intel 0000:00:1f.3: enabling device (0000 -> 0002)
[    3.178450] snd_hda_intel 0000:01:00.1: probe with driver
snd_hda_intel failed with error -2
[    3.203436] snd_hda_codec_alc882 hdaudioC0D0: ALC1150: SKU not
ready 0x00000000
[    3.203953] snd_hda_codec_alc882 hdaudioC0D0: autoconfig for
ALC1150: line_outs=3 (0x14/0x15/0x16/0x0/0x0) type:line
[    3.203956] snd_hda_codec_alc882 hdaudioC0D0:    speaker_outs=0
(0x0/0x0/0x0/0x0/0x0)
[    3.203958] snd_hda_codec_alc882 hdaudioC0D0:    hp_outs=1
(0x1b/0x0/0x0/0x0/0x0)
[    3.203959] snd_hda_codec_alc882 hdaudioC0D0:    mono: mono_out=0x0
[    3.203960] snd_hda_codec_alc882 hdaudioC0D0:    dig-out=0x11/0x1e
[    3.203961] snd_hda_codec_alc882 hdaudioC0D0:    inputs:
[    3.203961] snd_hda_codec_alc882 hdaudioC0D0:      Rear Mic=0x18
[    3.203962] snd_hda_codec_alc882 hdaudioC0D0:      Front Mic=0x19
[    3.203963] snd_hda_codec_alc882 hdaudioC0D0:      Line=0x1a
[    3.215858] input: HDA Intel PCH Rear Mic as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input7
[    3.215892] input: HDA Intel PCH Front Mic as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input8
[    3.215915] input: HDA Intel PCH Line as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input9
[    3.215940] input: HDA Intel PCH Line Out Front as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input10
[    3.215965] input: HDA Intel PCH Line Out Surround as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input11
[    3.215991] input: HDA Intel PCH Line Out CLFE as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input12
[    3.216015] input: HDA Intel PCH Front Headphone as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input13
[    3.218030] snd_hda_codec_alc882 hdaudioC0D0: hda-codec: reconfiguring
[    3.301976] snd_hda_codec_alc882 hdaudioC0D0: ALC1150: SKU not
ready 0x00000000
[    3.302496] snd_hda_codec_alc882 hdaudioC0D0: autoconfig for
ALC1150: line_outs=3 (0x14/0x15/0x16/0x0/0x0) type:line
[    3.302500] snd_hda_codec_alc882 hdaudioC0D0:    speaker_outs=0
(0x0/0x0/0x0/0x0/0x0)
[    3.302502] snd_hda_codec_alc882 hdaudioC0D0:    hp_outs=1
(0x1b/0x0/0x0/0x0/0x0)
[    3.302504] snd_hda_codec_alc882 hdaudioC0D0:    mono: mono_out=0x0
[    3.302505] snd_hda_codec_alc882 hdaudioC0D0:    dig-out=0x11/0x1e
[    3.302506] snd_hda_codec_alc882 hdaudioC0D0:    inputs:
[    3.302507] snd_hda_codec_alc882 hdaudioC0D0:      Rear Mic=0x18
[    3.302509] snd_hda_codec_alc882 hdaudioC0D0:      Front Mic=0x19
[    3.302510] snd_hda_codec_alc882 hdaudioC0D0:      Line=0x1a
[    3.314048] input: HDA Intel PCH Rear Mic as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input14
[    3.314094] input: HDA Intel PCH Front Mic as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input15
[    3.314136] input: HDA Intel PCH Line as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input16
[    3.314178] input: HDA Intel PCH Line Out Front as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input17
[    3.314218] input: HDA Intel PCH Line Out Surround as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input18
[    3.314259] input: HDA Intel PCH Line Out CLFE as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input19
[    3.314297] input: HDA Intel PCH Front Headphone as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input20

$ cat /sys/module/snd_hda_intel/parameters/power_save

10


------------------------------------------------------------------------------------------------------
BAD 7.4rc7 (from manjaro)

$ grep . /sys/bus/hdaudio/devices/*/power/control
/sys/bus/hdaudio/devices/*/power/autosuspend_delay_ms
/sys/bus/hdaudio/devices/hdaudioC0D0/power/control:auto
grep: /sys/bus/hdaudio/devices/hdaudioC0D0/power/autosuspend_delay_ms:
Input/output error


$ sudo dmesg | grep -iE 'hda|snd|reconfig'
[    3.063453] snd_hda_intel 0000:00:1f.3: enabling device (0000 -> 0002)
[    3.063887] snd_hda_intel 0000:01:00.1: probe with driver
snd_hda_intel failed with error -2
[    3.084263] snd_hda_codec_alc882 hdaudioC0D0: ALC1150: SKU not
ready 0x00000000
[    3.084762] snd_hda_codec_alc882 hdaudioC0D0: autoconfig for
ALC1150: line_outs=3 (0x14/0x15/0x16/0x0/0x0) type:line
[    3.084765] snd_hda_codec_alc882 hdaudioC0D0:    speaker_outs=0
(0x0/0x0/0x0/0x0/0x0)
[    3.084766] snd_hda_codec_alc882 hdaudioC0D0:    hp_outs=1
(0x1b/0x0/0x0/0x0/0x0)
[    3.084768] snd_hda_codec_alc882 hdaudioC0D0:    mono: mono_out=0x0
[    3.084768] snd_hda_codec_alc882 hdaudioC0D0:    dig-out=0x11/0x1e
[    3.084769] snd_hda_codec_alc882 hdaudioC0D0:    inputs:
[    3.084770] snd_hda_codec_alc882 hdaudioC0D0:      Rear Mic=0x18
[    3.084771] snd_hda_codec_alc882 hdaudioC0D0:      Front Mic=0x19
[    3.084772] snd_hda_codec_alc882 hdaudioC0D0:      Line=0x1a
[    3.096805] input: HDA Intel PCH Rear Mic as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input7
[    3.096832] input: HDA Intel PCH Front Mic as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input8
[    3.096854] input: HDA Intel PCH Line as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input9
[    3.096876] input: HDA Intel PCH Line Out Front as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input10
[    3.096899] input: HDA Intel PCH Line Out Surround as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input11
[    3.096919] input: HDA Intel PCH Line Out CLFE as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input12
[    3.097320] input: HDA Intel PCH Front Headphone as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input13
[    3.098960] snd_hda_codec_alc882 hdaudioC0D0: hda-codec: reconfiguring
[    3.195400] snd_hda_codec_alc882 hdaudioC0D0: ALC1150: SKU not
ready 0x00000000
[    3.196022] snd_hda_codec_alc882 hdaudioC0D0: autoconfig for
ALC1150: line_outs=3 (0x14/0x15/0x16/0x0/0x0) type:line
[    3.196034] snd_hda_codec_alc882 hdaudioC0D0:    speaker_outs=0
(0x0/0x0/0x0/0x0/0x0)
[    3.196041] snd_hda_codec_alc882 hdaudioC0D0:    hp_outs=1
(0x1b/0x0/0x0/0x0/0x0)
[    3.196047] snd_hda_codec_alc882 hdaudioC0D0:    mono: mono_out=0x0
[    3.196051] snd_hda_codec_alc882 hdaudioC0D0:    dig-out=0x11/0x1e
[    3.196055] snd_hda_codec_alc882 hdaudioC0D0:    inputs:
[    3.196059] snd_hda_codec_alc882 hdaudioC0D0:      Rear Mic=0x18
[    3.196064] snd_hda_codec_alc882 hdaudioC0D0:      Front Mic=0x19
[    3.196068] snd_hda_codec_alc882 hdaudioC0D0:      Line=0x1a
[    3.211988] input: HDA Intel PCH Rear Mic as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input14
[    3.212115] input: HDA Intel PCH Front Mic as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input15
[    3.212231] input: HDA Intel PCH Line as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input16
[    3.212357] input: HDA Intel PCH Line Out Front as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input17
[    3.212490] input: HDA Intel PCH Line Out Surround as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input18
[    3.212605] input: HDA Intel PCH Line Out CLFE as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input19
[    3.212710] input: HDA Intel PCH Front Headphone as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input20


$ cat /sys/module/snd_hda_intel/parameters/power_save

10


--------------------------------------------------------------------------------------------------------
GOOD 7.4rc7 compiled with reverted commit
d1706f9da9f40dffe8621cc0ee03b847f41f1d6d:

$ grep . /sys/bus/hdaudio/devices/*/power/control
/sys/bus/hdaudio/devices/*/power/autosuspend_delay_ms
/sys/bus/hdaudio/devices/hdaudioC0D0/power/control:auto
/sys/bus/hdaudio/devices/hdaudioC0D0/power/autosuspend_delay_ms:10000

$ dmesg | grep -iE 'hda|snd|reconfig'
[    3.135687] snd_hda_intel 0000:00:1f.3: enabling device (0000 -> 0002)
[    3.135938] snd_hda_intel 0000:01:00.1: probe with driver
snd_hda_intel failed with error -2
[    3.162402] snd_hda_codec_alc882 hdaudioC0D0: ALC1150: SKU not
ready 0x00000000
[    3.162902] snd_hda_codec_alc882 hdaudioC0D0: autoconfig for
ALC1150: line_outs=3 (0x14/0x15/0x16/0x0/0x0) type:line
[    3.162905] snd_hda_codec_alc882 hdaudioC0D0:    speaker_outs=0
(0x0/0x0/0x0/0x0/0x0)
[    3.162906] snd_hda_codec_alc882 hdaudioC0D0:    hp_outs=1
(0x1b/0x0/0x0/0x0/0x0)
[    3.162907] snd_hda_codec_alc882 hdaudioC0D0:    mono: mono_out=0x0
[    3.162908] snd_hda_codec_alc882 hdaudioC0D0:    dig-out=0x11/0x1e
[    3.162909] snd_hda_codec_alc882 hdaudioC0D0:    inputs:
[    3.162910] snd_hda_codec_alc882 hdaudioC0D0:      Rear Mic=0x18
[    3.162911] snd_hda_codec_alc882 hdaudioC0D0:      Front Mic=0x19
[    3.162912] snd_hda_codec_alc882 hdaudioC0D0:      Line=0x1a
[    3.205371] input: HDA Intel PCH Rear Mic as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input7
[    3.205397] input: HDA Intel PCH Front Mic as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input8
[    3.205541] input: HDA Intel PCH Line as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input9
[    3.205593] input: HDA Intel PCH Line Out Front as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input10
[    3.205643] input: HDA Intel PCH Line Out Surround as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input11
[    3.205692] input: HDA Intel PCH Line Out CLFE as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input12
[    3.205739] input: HDA Intel PCH Front Headphone as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input13
[    3.207965] snd_hda_codec_alc882 hdaudioC0D0: hda-codec: reconfiguring
[    3.438163] snd_hda_codec_alc882 hdaudioC0D0: ALC1150: SKU not
ready 0x00000000
[    3.439059] snd_hda_codec_alc882 hdaudioC0D0: autoconfig for
ALC1150: line_outs=3 (0x14/0x15/0x16/0x0/0x0) type:line
[    3.439061] snd_hda_codec_alc882 hdaudioC0D0:    speaker_outs=0
(0x0/0x0/0x0/0x0/0x0)
[    3.439062] snd_hda_codec_alc882 hdaudioC0D0:    hp_outs=1
(0x1b/0x0/0x0/0x0/0x0)
[    3.439063] snd_hda_codec_alc882 hdaudioC0D0:    mono: mono_out=0x0
[    3.439064] snd_hda_codec_alc882 hdaudioC0D0:    dig-out=0x11/0x1e
[    3.439064] snd_hda_codec_alc882 hdaudioC0D0:    inputs:
[    3.439065] snd_hda_codec_alc882 hdaudioC0D0:      Rear Mic=0x18
[    3.439066] snd_hda_codec_alc882 hdaudioC0D0:      Front Mic=0x19
[    3.439067] snd_hda_codec_alc882 hdaudioC0D0:      Line=0x1a
[    3.453903] input: HDA Intel PCH Rear Mic as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input14
[    3.453928] input: HDA Intel PCH Front Mic as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input15
[    3.453949] input: HDA Intel PCH Line as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input16
[    3.453971] input: HDA Intel PCH Line Out Front as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input17
[    3.453990] input: HDA Intel PCH Line Out Surround as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input18
[    3.454010] input: HDA Intel PCH Line Out CLFE as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input19
[    3.454028] input: HDA Intel PCH Front Headphone as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input20

$ cat /sys/module/snd_hda_intel/parameters/power_save

10

-- 
German Pacenza
