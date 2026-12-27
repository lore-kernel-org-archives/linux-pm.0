Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798367352;
	b=wS6WeWUw54DDqeLHZTl971gaH+2iw3sgbQv5Xz/AXG4aX3gfkGPUvURHy8IFaFHwE+tD
	 J2rwSN8iYd6Bn4+TP3bB8hZWl/6mGoNUuZby7kqshdl+mEBya2GYw/QdpXd7gAMglWwfS
	 w+FZwYa+eA7E0aXj3LMHoKRTi1Em3xXHPFzXBmP2fJLchUa3u0xibZpYQVG79YfBYAQrN
	 q0c0gTXdXoLE/jbmEewrStadVSMMWhJVu7n+IpdIApJWMxBjil3qDfVejvFwB9JlIM55Y
	 oe83k7MlLWbbEIqeJAnZynJByTym41IneUDFY80Lo4K6RSkf1IpnMbdthRxCldY21QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798367352;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=pYGJtk++f68sAYO5GA6XP0lNA6+mQ5ncX4pJ3UeD1N8=;
	b=SyVkl1Nb9dg9B1D7CQe7OgO6EnWmOJA8mLFPPormpsQrcxV8RxJDA57eS/fMFobBiTOk
	 RMl4eB53K56I9aAtJPzJ5znWCXkcJN85ErFJ1+5r1hp8KUe2qHEWfAMO4uZiyGxrh0qOU
	 pV1YOT5MmQVzjsRhWs8pzQHUaoWnjGU4ESkERXiv4lgKrdwMRP25zYC+cvlQyXiW76z8D
	 /gsQp2jvXLoInJOPN5+qeVzBS6OlDqqWGDvr5o2Rduzy9Xn5I7+7yb0VYOcWpbYDJXS5U
	 /82E/BzPDVAbufveL4usQ7zGR4t9ke64VJJJc7juRlq0I927ZWR98/uiI7M2D+/VzYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=joshuagrisham.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E63606A31F
	for <linux-pm@vger.kernel.org>; Sun, 27 Dec 2026 10:29:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1E63606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=joshuagrisham.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-92446832f5cso36468136d6.3
        for <linux-pm@vger.kernel.org>; Sun, 27 Dec 2026 02:29:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798367351; x=1798972151;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pYGJtk++f68sAYO5GA6XP0lNA6+mQ5ncX4pJ3UeD1N8=;
        b=lwtBkY8mjxgR8YDDbqa7uJkAYo4CUVdCvnmB9NPQkr8uDwRNLugTLMAJAyggegiw6B
         FPQXFHDoCHz7ocgOhYf3iydNhaMI7pK9xy0vPU+SOIb5TOl98kQIbRcUgJ/zeVlKokf3
         p+Q7qetsgSB0/YGxuvamRucMTVRG3onkfo9H+R7jTXFYibPoehhQc4ooPO47zJYhp1F4
         RdIY4aMPrAXq9+7tlQpTQa2CvOeLkHNLn3/w/45O4STH9/j+Ee8UJCOIzfJw3ZBYh6OU
         rEUD6je6qYgPRiF+ACm3L4vVGBHkUGWkIv4JcZLB5oPE/fTObY9xBCu8erPnygOUbDxk
         2YtA==
X-Forwarded-Encrypted: i=1; AL+hErFmvUAzSqiddPJI8ZqeAOoAUhD/YvEpMAQBn8TJ9O6PGQoQDozgPcvnQRGz2iq6U1wwGcnbZ1OFng==@vger.kernel.org
X-Gm-Message-State: AB4q+uGuMJBQlSjRAolUAG8/r7Akau20IMN/5jF8YI88M4NdBTos345O
	cAQuq6C1hNX6z+sc9uq5I05DCI94pO/UlEsgw+p4vFgnMqpmwP5mvDylj41tNrNgXgg=
X-Gm-Gg: AZFdTZfMGDHcAVy+prBsWngwgumr8a83i6FGWHZYv8xB7W0p0x9uGH2NdnlLQ0fQEs0
	CZ+lVMRl2ZZXH0V3UjDd0EaSQgMIh7n5aSOjM9AI3aBR1gQf4IsVXzmr383q59Ke9Nmr4Vk0+qn
	NXbzTWkQf/U2eMKsjEJai6Sqro9Emu+GmKaiVVWEg6gnlhkfO7XSeiwxL+ufJagqlUQsi1Qjl4v
	K/JWbpEWUZnxFb1C2OoD0Iwa/082qFxseeRynjinhQXf/B/psdebxf2guMqkR+93/xCjsul1yYq
	LAI1ZpbYoIY8IZI5q0YOUxnndnLgj0xbDJyC5HOk008TaT1jxygUH5SS7v8EXapI6z0QzBDzvEP
	jEuEP2sxHD7AM6hHsvlejRghDG/FK1vKOa9wD20DTiLPLBtuz5tewNErCa1JyPJ0DIPzgDpeG7J
	3itOuxgBxoc24qaj1Lt52xLBpJV08KcnzG2ijueFb+q24tNJaW7WMY+4R+6R0KhzAOihTNtSISC
	uWtKPbQwyEBGLzfdn/OGG0i78/rmWrBeZipqEYvhQzTnhaGT39k96AfLWrYXxhquZC1NcbOe+jo
	Zo7Ffxkb2JZg5TG05/zuX6rd4Sa6F4F2L/tOHZv/iKdFF6udU1W2Bvn4rwLIvZTSOAS8OhijPA1
	osNHwTz+6Z+/Wo7U2Y/k=
X-Received: by 2002:a05:6214:2b8b:b0:924:95b9:b013 with SMTP id 6a1803df08f44-9249fe7da33mr298232536d6.49.1798367350890;
        Sun, 27 Dec 2026 02:29:10 -0800 (PST)
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com. [209.85.160.180])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249900e86esm162766216d6.12.2026.12.27.02.29.10
        for <linux-pm@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 02:29:10 -0800 (PST)
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5608e3fb9f5so57612761cf.1
        for <linux-pm@vger.kernel.org>; Sun, 27 Dec 2026 02:29:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFEdxcgMseGKmpL6x0f8cf2U91rwlRaj79DJZBxkfJlZwDg9k7X9OfqeaDWuhzrLcoFacbZKgi1rw==@vger.kernel.org
X-Received: by 2002:a05:622a:1922:b0:560:75eb:2ef2 with SMTP id
 d75a77b69052e-5608f488dffmr275518321cf.73.1798367350118; Sun, 27 Dec 2026
 02:29:10 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <12b6193a-c0a8-40f7-a7f3-b6f5fea9a8e9@jcenatus.net>
In-Reply-To: <12b6193a-c0a8-40f7-a7f3-b6f5fea9a8e9@jcenatus.net>
From: Joshua Grisham <josh@joshuagrisham.com>
Date: Sun, 27 Dec 2026 11:28:58 +0100
X-Gmail-Original-Message-ID: <CAMF+KeaCT5wKPQ=dQebioa661snWLe-QipLRvWm7JNhEKNNmfw@mail.gmail.com>
X-Gm-Features: Aa3M54rAXM6gWqXZCLjcOIxcyQnOG9JvFM2UMKR2jD9yZq1aaA_xgBa1M2tZSHM
Message-ID: <CAMF+KeaCT5wKPQ=dQebioa661snWLe-QipLRvWm7JNhEKNNmfw@mail.gmail.com>
Subject: Re: [BUG] thermal: intel: SoC Power Slider masks OEM quiet platform
 profile on Panther Lake
To: Jean-Luc Cenatus <contact@jcenatus.net>
Cc: rafael@kernel.org, daniel.lezcano@kernel.org, linux-pm@vger.kernel.org, 
	rui.zhang@intel.com, lukasz.luba@arm.com, josh@joshuagrisham.com, 
	hansg@kernel.org, ilpo.jarvinen@linux.intel.com, 
	platform-driver-x86@vger.kernel.org, rafael.j.wysocki@intel.com
Content-Type: text/plain; charset="UTF-8"

Hi Jean-Luc,

Thank you for the clear report!

I believe this is already fixed in mainline by 995c3787255d ("thermal:
intel: int340x: Add 'quiet' to hidden choices of SoC power slider"),
which will be in 7.5. With that, "quiet" should show up in the global
platform_profile_choices again.

Could you test it when 7.5-rc1 is out? Feel free to reply here with the
result if you would like.

From what I can tell the link to your issue was here:
https://github.com/joshuagrisham/samsung-galaxybook-extras/issues/120

Thank you again!

Best regards,
Joshua

Den tors 24 dec. 2026 kl 17:08 skrev Jean-Luc Cenatus <contact@jcenatus.net>:
>
> Hi,
>
> I would like to report an interoperability issue between the Intel SoC
> Power Slider and the samsung-galaxybook platform profile driver on a
> Panther Lake-based laptop.
>
> I have also reported this issue to the samsung-galaxybook driver maintainer:
>
> https://github.com/joshuagrisham/samsung-galaxybook-extras/issues/95
>
> System information:
>
> - Device: Samsung Galaxy Book6 Ultra
> - CPU: Intel Core Ultra X7 358H (Panther Lake)
> - ACPI HID: SAM0430
> - Distribution: Fedora 45
> - Kernel: 7.3.9-300.fc45.x86_64
> - Power management: TuneD / tuned-ppd 2.29.0 (KDE Plasma)
>
> Both drivers register a platform profile handler, but expose different
> sets of supported profiles:
>
> ```
> $ grep -H . /sys/class/platform-profile/*/{name,choices}
> /sys/class/platform-profile/platform-profile-0/name:samsung-galaxybook
> /sys/class/platform-profile/platform-profile-1/name:SoC Power Slider
> /sys/class/platform-profile/platform-profile-0/choices:low-power quiet
> balanced performance
> /sys/class/platform-profile/platform-profile-1/choices:low-power
> balanced performance
> ```
>
> As a result, the global platform profile interface exposes only:
>
> ```
> $ cat /sys/firmware/acpi/platform_profile_choices
> low-power balanced performance
> ```
>
> While this is consistent with the platform profile framework's
> intersection semantics, it prevents userspace power management services
> from selecting the OEM-specific quiet profile through the global interface.
>
> This issue appears to be related to the following commit enabling the
> SoC Power Slider on Panther Lake:
>
> https://github.com/torvalds/linux/commit/018d046a1a
>
> I have not performed a kernel bisect to confirm this.
>
> The Intel handler is registered by proc_thermal_pci:
>
> ```
> $ readlink -f /sys/class/platform-profile/platform-profile-1/device/driver
> /sys/bus/pci/drivers/proc_thermal_pci
> ```
>
> The processor_thermal_soc_slider module is a dependency of
> processor_thermal_device and does not appear to expose a parameter for
> selectively disabling its platform profile handler:
>
> ```
> $ modinfo -p processor_thermal_soc_slider
> slider_balance:Set slider default value for balance
> slider_offset:Set slider offset
> ```
>
> A possible userspace workaround is to configure TuneD to bypass the
> global platform profile interface and target the Samsung handler
> directly. However, this requires system-specific configuration and does
> not address the underlying interoperability issue.
>
> Would it be appropriate to:
>
> - Provide a mechanism to selectively disable the Intel SoC Power Slider
> platform profile handler while preserving the remaining Intel thermal
> management functionality?
> - Allow OEM platform profile handlers to take precedence where appropriate?
> - Address this through another mechanism in the platform profile framework?
>
> I would appreciate your guidance on the intended coexistence of these
> handlers and the preferred upstream solution.
>
> I am happy to provide additional diagnostic information or test patches.
>
> Thanks!
