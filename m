Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509812;
	b=T/8co0xX/MleVjIixWYTlfMJI1D0d1e+dlEy7+9cFZO4KcwPLbDTS7nvi37cDcGUqU7E
	 lApv8LMQtxCrdQvEq9M5UszlDWhkGPUjxYz47uyMpebHakm7uplQi4Uvw9QDVmplw+xns
	 P1nJj6ph0WmmMbaNQTi/pZLxEHjFGFySXQLIhZWG5mJ2pkVd9zxc0Fr4yKljILPdBpqIv
	 c11SAEOxTEcR8JreWH9b4CMefWdv0GLfUEe3B+08pWuUUiGc54qQtnPZ7XwaUEN53N7CZ
	 Sta5letAIQVppa9BYmpGOQDpGR1MjldtlIYzNO9mq245xhlRZmgg4UMmu0qxRijd0Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509812;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qNzD1Jiu1Ne5pJXMLUK8O3Lssjsfpt789dOLDxOdJ9c=;
	b=YFOPFYXIdNFgcg1dbspD0XjZkeBFppvTaB5pFPaoLfcRPRmTSn1gc5+gqJ/Ufrkvu8ok
	 qh2iouQTnYBSZWyOjk49BNyDwFH/GfKGT8gdgwaJXsk7NW+A7re+BNEeTDe9GpwXDmQp9
	 MkRKjb1r9Sxw9wDOlekOoSdbCyZwPh3kxkQ75bbS8de01/MdM8e4nky1khdR/A5b3ZAqG
	 PTJV3eV1MEWvHBAvOn8s0BWha8T+sZRGfycvvGRk7ShwFZiWlmvZBYucfHIAFDNHDwZmV
	 08Lk0kLWEUjcZWci7WC7ROTZt7cyQTSjNV6E3lD7N09lX0D73fhMcEoSG/FYWp8oCTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAT1SNju;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B74BF606A31D;
	Thu, 17 Dec 2026 12:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAT1SNju
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01AC41F00936;
	Thu, 17 Dec 2026 12:16:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797509812;
	bh=qNzD1Jiu1Ne5pJXMLUK8O3Lssjsfpt789dOLDxOdJ9c=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=GAT1SNjuvJwFm587KSmuNkLO9/BGDMaTDeriRUfAnQnw0Rb2RLh0NAAL1TYv8vrAE
	 UCqH0MBlmHJCDzLJLk9NUF921GZMrHQidIsMa1ljTIMGkZJ8QZCN+wVq+S2+ejm1pI
	 YNfXaic6w+KxU6eaXjDFCreCKVhZWqlp8h+w5l9xlZ8/CfXOvXi1LEwKHo1c6b83B2
	 nFdNslcsH642/g6j4BphW+NYRUWF4Zg5HaJ5nG98M7vF1ApVf6io0OGfMzP886A51a
	 eaoxOIAYrO/qoKKIzP5nwPoKSAVu+9hsPzHbeKxkiE49QcKwFTvztA33kZgeYK6z+a
	 4vHgRX0iCylBg==
Message-ID: <56abfef7-b463-4800-97dc-f6f53204206c@kernel.org>
Date: Thu, 17 Dec 2026 13:16:48 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [REGRESSION] PipeWire startup delay after d1706f9da9f4
To: German Pacenza <germanp1982@gmail.com>,
 Thorsten Leemhuis <regressions@leemhuis.info>
Cc: linux-pm@vger.kernel.org, driver-core@lists.linux.dev,
 regressions@lists.linux.dev, LKML <linux-kernel@vger.kernel.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>
References: <CAMkDn1mSpwRn8Aggg-rbDh+Ck8YC72g8LvkuMF5738nJBHurGA@mail.gmail.com>
 <6bf3c23d-b6a3-4932-8cdc-a6956191bb9e@leemhuis.info>
 <5183fe3d-766f-43b5-aebd-e47b2358b1c1@kernel.org>
 <CAMkDn1m_GAsunRW__EvDL-3nyedviArhc+M-3WP1awi_kuwXWg@mail.gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <CAMkDn1m_GAsunRW__EvDL-3nyedviArhc+M-3WP1awi_kuwXWg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 10-Dec-26 12:09, German Pacenza wrote:
> Joshua Crofts <crofts@kernel.org> writes:
> 
>> Hello German, thanks for bisecting,
>>
>> Any chance you could send the PipeWire messages from dmesg during boot?
> 
> Hi, there are no pipewire/wireplumber messages in dmesg.
> According to the clanker:
> 
>  The ~9.7-second delay reproduced cleanly on restart (07:29:39.398 →
> 07:29:49.155). Rather than a single 10-second hang, every ALSA PCM
> open (spa.alsa: pa_alsa_open_by_device_string and spa_alsa_open) is
> taking ~205–220 ms each:
> 
>  - WirePlumber probes ~40+ ALSA device strings (surround21:0,
> surround40:0, surround41:0, surround50:0, surround51:0, surround71:0,
> front:0, iec958:0, a52:0, hw:0,0, hw:0,1, hw:0,2, etc.), each taking
> ~210 ms (~9.5s total).
>  - PipeWire also hits the same ~210 ms delay on each spa_alsa_open
> call (front:0 playback/capture).
> 
> This is extracted from the wireplumber logs:
> Dec 10 07:29:42.930873 KRONOS wireplumber[3615]: D spa.alsa
> [alsa-mixer.c:5180:pa_alsa_profile_set_probe]: Looking at profile
> output:analog-stereo
> Dec 10 07:29:42.930894 KRONOS wireplumber[3615]: D spa.alsa
> [alsa-mixer.c:5189:pa_alsa_profile_set_probe]: Checking for playback
> on Analog Stereo (analog-stereo)
> Dec 10 07:29:42.930910 KRONOS wireplumber[3615]: D spa.alsa
> [alsa-util.c:714:pa_alsa_open_by_device_string]: Trying front:0 with
> SND_PCM_NO_AUTO_FORMAT ...
> Dec 10 07:29:43.146097 KRONOS wireplumber[3615]: I spa.alsa
> [alsa-util.c:724:pa_alsa_open_by_device_string]: ALSA device open
> 'front:0' playback: 0x55b99fa6a510
> Dec 10 07:29:43.146295 KRONOS wireplumber[3615]: D spa.alsa
> [alsa-util.c:327:pa_alsa_set_hw_params]: Maximum hw buffer size is
> 21845 ms
> Dec 10 07:29:43.158642 KRONOS wireplumber[3615]: D spa.alsa
> [alsa-util.c:341:pa_alsa_set_hw_params]: Set buffer size first (to
> 4800 samples), period size second (to 1200 samples).
> Dec 10 07:29:43.158684 KRONOS wireplumber[3615]: D spa.alsa
> [alsa-mixer.c:5237:pa_alsa_profile_set_probe]: Profile
> output:analog-stereo supported.
> 
> 

Hi German, sorry for the late reply.

Thanks for this. One last check - could you run the following commands on the bad kernel
and the reverted kernel?

grep . /sys/bus/hdaudio/devices/*/power/control /sys/bus/hdaudio/devices/*/power/autosuspend_delay_ms
dmesg | grep -iE 'hda|snd|reconfig'
cat /sys/module/snd_hda_intel/parameters/power_save

Thanks!

-- 
Kind regards,
Joshua Crofts
