Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280160;
	b=bgOSFJKrfHUTr/5TLLJwzp5Zy4HNOjtni1SR4+XeMcgk7traFlpXTnJv0vljl1sxCsiA
	 gcHsLfdTdF72UeKEZGbo9npfHHzLqS3n7IuAgbeVr2keJgBh+VaqEdHK5tnekfecvcoLC
	 jkCHGS+tC/U6HV2qTzaKp4SzKYcg/xYpOwTLXQ4HUr4rABVfTdlAjYOtfeyejsDFBMkwP
	 QeL8aJDGxCQ1yQdPLmsWK8g2QxFA/Q8OG2UO+aSvr54UCpYA/FJNJPNbJVYr0a00/tAU/
	 B1nSp+50YKyl/y/Ot6SaOMNSBR6/7Sjo7UmmFwBBg2leSXnsBkjKqqS+IFg1Uh9s9bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280160;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HwfSRv9NbxXeKph5ivS+LbR1bbYdUMni9EkS3Irsxl0=;
	b=fVZe5aPT0fuEQ8Iw2ACS0ad6uDZLdPoNiWNGhXZ63A0lvA0ZyEmInP08xm1BgssjBeEj
	 49NIMShZ6LoC5Lc9s0z4dOxYVroroWNIO/ZBmWBXr0AHRK2GBT/OynyA5za5npBdn+Epe
	 DIPyVHvRRHQEo1jts0G+IqBNbb9QQYlbSGS+EzQsW4/7v0VuKjavDNLuBAsIPvQ4C5Cnl
	 CvjwMu2U4fA+JJktrKjSAjRt9B2GTMnAnFUi/XvD+KaleynZSLjCClIJ6nsFdxtNTwUbd
	 Qb7Bl7emwoNk89cdnWT7ddqqKlmwi6EAt0/CiM5oHtozv5CnjF0SdpnWEYX2+S98bDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kL8j/Ag3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA727606A31D;
	Mon, 14 Dec 2026 20:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kL8j/Ag3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31FB11F00936;
	Mon, 14 Dec 2026 20:29:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280160;
	bh=HwfSRv9NbxXeKph5ivS+LbR1bbYdUMni9EkS3Irsxl0=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=kL8j/Ag3ZXT1VtMA619/mii99t+6x7LHk/sEXxNE2yQyd0Hc8R66Pp9QPEkDpZ5G1
	 kczW9Cy58Zzx/NPoyW9YY9U+KC6BA2vFXEtdXbNKwbp44TIkdsPXIDJ1cmL+MK+32C
	 ucpzZbWj+fI7uuvlK2VgqRgl/ijSksJqqkHeNZbHjKl8vboGapREfTf4ekN7TKwv9y
	 Sio+7d5C64H2MG/mOEOopfiN+ihSN9VoUVIg1meep69BLzdQBBzoxBNnjKFnloktA8
	 RuQ/BM/Apr+SabLsA5QoroEok/2BIrR8JGKIFfijuDlFx/+xf8aruC5oh1r6t8O8kF
	 QyUCyZqe4LSCg==
Date: Mon, 14 Dec 2026 14:29:19 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Stanislav Kobolev <anonaboba@gmail.com>
Cc: linux-pci@vger.kernel.org, linux-sound@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: [BUG] Repeated PCIe AER recovery failures on NVIDIA HDA
 (10de:22eb)
Message-ID: <20261214202919.GA2493655@bhelgaas>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAB96pQX2Fg6ApchYBz4q1ePDaafCCjsWdDKZyZL7ApgqDczC0Q@mail.gmail.com>

[+cc linux-pm]

On Sat, Dec 12, 2026 at 07:00:41PM +0200, Stanislav Kobolev wrote:
> Hi,
> 
> I recorded a burst of PCIe AER errors on the NVIDIA display-audio
> function of an ASUS TUF Gaming F16 FX608JPR. AER reported that recovery
> failed. I'm reporting the PCIe errors; I haven't confirmed an audio
> outage or a GPU failure.
> 
> System:
> - Kernel: 7.3.7-3-cachyos-eac
> - Endpoint: 0000:01:00.1, NVIDIA GB206 HDA [10de:22eb], snd_hda_intel
> - Upstream PCIe root port: 0000:00:01.0
> 
> On 2026-12-08, from 12:03:43 to 12:09:24 (UTC+02:00), the kernel
> logged 1,323 "AER: can't recover (no error_detected callback)" lines
> for this endpoint. They were all part of one burst in one boot, not
> separate incidents. Here is an excerpt from the start of the burst
> (wrapped for mail):
> 
> pcieport 0000:00:01.0: AER: Multiple Uncorrectable (Non-Fatal) Error
>     messages received, first one from 0000:01:00.1
> snd_hda_intel 0000:01:00.1: PCIe Bus Error: severity=Uncorrectable
>     (Non-Fatal)
> snd_hda_intel 0000:01:00.1:   device [10de:22eb]
>     error status/mask=00100000/00400000
> snd_hda_intel 0000:01:00.1: AER: can't recover
>     (no error_detected callback)
> pcieport 0000:00:01.0: AER: device recovery failed
> 
> The uncorrectable status bit indicates Unsupported Request. I don't
> know what triggered the burst. I did not capture a power-state change
> at the time, and I haven't reproduced it on a stock Arch kernel.
> 
> If it happens again, what PCIe or HDA logs or tracepoints would be most
> useful to capture before rebooting? I can follow up with those and
> lspci -nnvv output for both devices.

Gemini says this could be a runtime PM / D3cold mismatch where 01:00.0
powers down the shared package via RTD3 while snd_hda_intel is still
issuing MMIO accesses or polling codec state.

If it happens again, see if you can capture these before rebooting:

  sudo lspci -nnvvv -s 00:01.0 -s 01:00.0 -s 01:00.1
  grep . /sys/bus/pci/devices/0000:{00:01.0,01:00.0,01:00.1}/{power_state,runtime_status,runtime_usage,d3cold_allowed}
  sudo dmesg -T
  sudo trace-cmd record -e rpm -e hda -e ras:aer_event

If it's reproducible, you could try temporarily disabling D3cold on
the root port and both functions until the next reboot to see if this
makes a difference:

  echo 0 | sudo tee /sys/bus/pci/devices/0000:{00:01.0,01:00.0,01:00.1}/d3cold_allowed
