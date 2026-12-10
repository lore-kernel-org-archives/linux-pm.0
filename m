Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796900992;
	b=TZgvYCG4P7xye/f5yEoKMFdka3Q2jsReiKzase0dXPVloaf3jcru9olURP/9pZfPM5J7
	 ePDHCWtNS89tOcWxOum8EsZfkWuqs6egrfa4NncBmdNptAEteeMowbk0zBCgupnSls9M3
	 J6H1k1DxhGCqn3U3VKauKPP+UnkyTRp6Et2yAbV6A8EcQF678JeZfrM9vH8faf6katQng
	 Qd5miNMe7THQhsCfBrBiKCVvk4ZrNtfSxaKDxlQ8ihgV9riXoIKRGuEamwU2d3qLYyf5x
	 uG1+IN5GtV1AVCznAwpFlD2gPkjJwTpJOWEkbuL5cYwMmSwlEb+XzPN11y/sUjtK7sg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=q/SfSsxhVA4eNWh4VcKJUXVeVC5eF6JLWkAHufERf1g=;
	b=N5fsy1F4jrUeAe2vVZc5NjX15Mgy+XAWKmyKLOEfLA+iNCQMEzODq2zRGxJ+vldd6cll
	 3QPlycj9krp6LO1lsJiTZIr5wVaqXguWWlMT3WA012fXc8e0DtdgTK0Pi2x92LwYux7uK
	 nCsADuz2D57OsHPX4x9uV1xaCHqwiit83BWh19ovW2FYEIFwOi8dR9ugflvSAi1++L4P7
	 n27M/xyt6hZzrfIdE1cqgVcDF5Le3oj2qiVGdrNmRkpu4a31cIKSygcaJQ5mNe8rXKKOb
	 Z08wL2lngCLKdOXZ+fkMovkH+rycaM/Fg8hsXmWfIrBtkgnWc4hiuJhJDuHy63+qoaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UUH1qW9A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF6EA606A323
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF6EA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UUH1qW9A
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso2636204a12.3
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 03:09:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796900990; cv=none;
        d=google.com; s=arc-20260327;
        b=U5YbyrwRNfVxbcyTY3J3JpLcZ3+3EzwPcNFNWDfKTUMWDbPhOrATnD/TeB2zKb7Snk
         scPCDAOJc19Pyj2iUk/QF5qxzt66XdIM1txeSjXvpYeLaqB/j27YlR6WCqQ3nRYg950R
         kGLbcYyfxKyg/BX7VUjHaUyODlAL63ogeatOUN2bXoo2+PU74ytkFlsYdVSjMtvpTPz0
         rg3B0yRKZQbPXjKaIlIVnAkTmC6W8s/ohFH6zfunc7p/FA2CiQKddSLD+roNDzU9Tdb4
         WqLElrtUCw0zqWm4oxGqPnWgD6IvFwWwgpNzh9bDNlo9PSZX/62wwj5Yn6DF0ktQ7SPw
         VhmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=q/SfSsxhVA4eNWh4VcKJUXVeVC5eF6JLWkAHufERf1g=;
        fh=jykZjMAdgCD4olIp2itvtNg6o/QN67SLShgxKKZNTrI=;
        b=GmaOAOUs0m4l+MyNbeN6UKA6ydiXYIcUrT5rODFHRdDgKIki+7nVs+z1FQ+lXJfiXp
         7NmEykfQLtetrTdI7EfLieqHr4xCGnVLt11FVBPqUEcAhF5ZD1J962ig2ZZN2dlPQxwe
         EwgYuaskUHYtZt/zfWVTRlJtPAko+ZU7F9tUheqcwpd54N5kK1pjEMYiDqkKMG2cvaCj
         DfYi0xELhmzssCb/nshcDboSNAAQvzajtLGmBApXZRcEmJRPOdXjb7eYoJojy1BwE3gq
         g5OrylEmTO5P0Xboa3P8qLQiobUDlRL8Y0inwIR6I/L0JdN3tobrH/olUp8+u3sEigPp
         imXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796900990; x=1797505790; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q/SfSsxhVA4eNWh4VcKJUXVeVC5eF6JLWkAHufERf1g=;
        b=UUH1qW9AFmqQjFMxYJzcIJO86Khwn8Dy54Jt3QrV860qmAPsvhJrYchlVEQLKfRFpG
         9QdGCnH1+nIMP+g+Wvh9M6wNZUYKhPv4JoCSpqUCaOoXqs/8Nv4h1Id3THn/iI8Nwih2
         /SXamyhgYrIERlt7flkt79/nPn/s8zCR4ewo6SrJ+CRsA/k7vUMWNWYoHdvdFbFS9cMK
         C54Mdl0DQlKwRWV9x01waaFVmKLtRtqZdULoapeOxaFE2+Yp8ukSe/IzDR4wmn52K6wC
         /SWJjrK4uoLUOfivaRFsnP7yE+AvX4gOzmvvBkaaWOK6QUkVxYyPXfyEjpGGHXySbhdc
         snFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900990; x=1797505790;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q/SfSsxhVA4eNWh4VcKJUXVeVC5eF6JLWkAHufERf1g=;
        b=zLIczRjyGSQQvSuCCY6OyQ75ZEBAKqYyKSzMIAGNrY66zIsiWkmme+7yOzHQGQyY9v
         D7vqstGi3Dx5DgxM6SFIPzvffZ7zS8XOvPV4RtfJ2KFymtbi1qGQRj57zq5w24BOIygx
         mrL7yPRf0q5Wp9L6srHbpoynhWYNEvQYep4qkjI6eNbOXF4AKKbksqkEslFbQNEjq5NL
         kRH2tEqPiAkg0q45wzMG3f3Gf3ce8QixN2HifWSuv5zoFgCrMzkte5CJwEIQWnqKg45N
         9LSaqSxOzP8vBlPr18lzqYihiYXA3GTcz2fGVQLYsBcnQP8r93Im1dgJDpZvX1ICfnqa
         CIlQ==
X-Gm-Message-State: AB4q+uEdES3e7LyBJ5Zf8OxERsoVjvCdDFGjDYOo+xQZPlrDhKxD76df
	/BaE4hYQkFpI83hfcfTEwjenb1TzoqioQoDEyYiyLDrgeSDU54u6GoKNm77Lc/FfRCYzyDE0Emb
	YpM54zngvEXmnxW5oRQzZe9GUxjlUzeM=
X-Gm-Gg: AZFdTZdWQ0utLiSDIPEFIytKOxj5bIPsnzSxV6ok3msbsuqupK9xAU0LJu5bVaiSDmp
	Ch9urpZkoJlyVmldui64A+kYYtJokWDcZ/o+un3onRV88Wll2OoQnsLjca8XSCPjnCANAX3ZpyS
	bmCokYEuDShGy556pDW+uKKOYSiUurUypET3LoiIDxXU7NJSXCqHORNqnQ4Ee3bD2Mv7zOkUoFI
	nG5m0B/h1q3t0E2B2duc1N/joanem2YpGJOpUDkUwLU4JVzWapZTN5+6TS0amq/8BWo8z4x0Cev
	hllC8zoWWOw+cV18xbsumrcSogAgXiWL8n7MTI23iPBjOwNsfpxaAN+9PffREvr/Zf2wM9QAZDT
	J6MAX084fneCSIKLEh7z/L+a8ck1M4rxojMdf
X-Received: by 2002:a17:907:b043:20b0:c51:982e:28be with SMTP id
 a640c23a62f3a-c55963df8bemr346389866b.26.1796900990001; Thu, 10 Dec 2026
 03:09:50 -0800 (PST)
Received: from 801862187583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 10 Dec 2026 06:09:48 -0500
From: German Pacenza <germanp1982@gmail.com>
In-Reply-To: <5183fe3d-766f-43b5-aebd-e47b2358b1c1@kernel.org>
References: <CAMkDn1mSpwRn8Aggg-rbDh+Ck8YC72g8LvkuMF5738nJBHurGA@mail.gmail.com>
 <6bf3c23d-b6a3-4932-8cdc-a6956191bb9e@leemhuis.info> <5183fe3d-766f-43b5-aebd-e47b2358b1c1@kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 06:09:48 -0500
X-Gm-Features: Aa3M54q2rmIw3JYdNBL2lL1COlzivEQlRm5--a2_z6WtZuv760TsyY-3upWUdd8
Message-ID: <CAMkDn1m_GAsunRW__EvDL-3nyedviArhc+M-3WP1awi_kuwXWg@mail.gmail.com>
Subject: Re: [REGRESSION] PipeWire startup delay after d1706f9da9f4
To: Joshua Crofts <crofts@kernel.org>, Thorsten Leemhuis <regressions@leemhuis.info>
Cc: linux-pm@vger.kernel.org, driver-core@lists.linux.dev, 
	regressions@lists.linux.dev, LKML <linux-kernel@vger.kernel.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Joshua Crofts <crofts@kernel.org> writes:

> Hello German, thanks for bisecting,
>
> Any chance you could send the PipeWire messages from dmesg during boot?

Hi, there are no pipewire/wireplumber messages in dmesg.
According to the clanker:

 The ~9.7-second delay reproduced cleanly on restart (07:29:39.398 =E2=86=
=92
07:29:49.155). Rather than a single 10-second hang, every ALSA PCM
open (spa.alsa: pa_alsa_open_by_device_string and spa_alsa_open) is
taking ~205=E2=80=93220 ms each:

 - WirePlumber probes ~40+ ALSA device strings (surround21:0,
surround40:0, surround41:0, surround50:0, surround51:0, surround71:0,
front:0, iec958:0, a52:0, hw:0,0, hw:0,1, hw:0,2, etc.), each taking
~210 ms (~9.5s total).
 - PipeWire also hits the same ~210 ms delay on each spa_alsa_open
call (front:0 playback/capture).

This is extracted from the wireplumber logs:
Dec 10 07:29:42.930873 KRONOS wireplumber[3615]: D spa.alsa
[alsa-mixer.c:5180:pa_alsa_profile_set_probe]: Looking at profile
output:analog-stereo
Dec 10 07:29:42.930894 KRONOS wireplumber[3615]: D spa.alsa
[alsa-mixer.c:5189:pa_alsa_profile_set_probe]: Checking for playback
on Analog Stereo (analog-stereo)
Dec 10 07:29:42.930910 KRONOS wireplumber[3615]: D spa.alsa
[alsa-util.c:714:pa_alsa_open_by_device_string]: Trying front:0 with
SND_PCM_NO_AUTO_FORMAT ...
Dec 10 07:29:43.146097 KRONOS wireplumber[3615]: I spa.alsa
[alsa-util.c:724:pa_alsa_open_by_device_string]: ALSA device open
'front:0' playback: 0x55b99fa6a510
Dec 10 07:29:43.146295 KRONOS wireplumber[3615]: D spa.alsa
[alsa-util.c:327:pa_alsa_set_hw_params]: Maximum hw buffer size is
21845 ms
Dec 10 07:29:43.158642 KRONOS wireplumber[3615]: D spa.alsa
[alsa-util.c:341:pa_alsa_set_hw_params]: Set buffer size first (to
4800 samples), period size second (to 1200 samples).
Dec 10 07:29:43.158684 KRONOS wireplumber[3615]: D spa.alsa
[alsa-mixer.c:5237:pa_alsa_profile_set_probe]: Profile
output:analog-stereo supported.


--=20
German Pacenza
