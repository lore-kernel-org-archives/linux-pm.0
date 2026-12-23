Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009857;
	b=Ayx90hjDgprDdcUfGetHkysuvn7UrWl9e4asrJVGHPHL8SRE4hdJXcWSR7zCCpE507l3
	 9L3eK223Q0u1DHyQTtRlHpaw8tX9L3f0sFJP/Kv7O4Pkal9/KVMJRSlItmfmoOvPpbSkH
	 arsDHuSscmkK3eoRteY0dW0GPK9I8BHrJOBic67b8K7rIRiI6tIsPYnfeDjhWNBqnCZA3
	 yeAzfCnb3jtSTat6vLUB+Q9ns06G1C6J+qXKxpYdNTqgydddKobBPIg5h6Oayy/i8+wK2
	 b67qlKi4ZFDIzLTpvxwA+VdwV4hPSxV2ZxWLfP+v7KPdfNQJEkW5Fiy/M70XwE9OXyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rMAMjSexYsaHM4dIY1GjPUe3nJXN42N2+4M5BJ+jbdI=;
	b=zYxr8cfldW8a1a2QmApGmUODjmcCfzfh+L2U5I403xXs9bcXLCLkv/+SRdGU8W6AUEV7
	 3GvsoF8ddrAkj8WcPaVVkujwrNPzYCZEwGOH7ZI5yNR+1sYxVQLeYflCT/Kc39AEB4Z3z
	 BXZIjtK5En7g35/hrUi3g8Kkdsb9+WOXNiMtn7VCkhpqgV0ZSZ8uY3PrYXnCVVOaZ3esr
	 2Hbb6NpP8FdfSwz7oXBogcU2Qp+3jygDCWBNgE7wOgMkAluU6crh1L993wVo7eJHkHCMF
	 PNy7HCXeOYvkIqgZ2raVJx4S2hV/Z5mAUnNtrCAYjsD2jIB4tvGSQYo3v3VGQYcjxWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BcdBxh8H;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BFC0606A31A
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 07:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BFC0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BcdBxh8H
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b957ad05caso162568a91.0
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 23:10:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798009856; x=1798614656; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rMAMjSexYsaHM4dIY1GjPUe3nJXN42N2+4M5BJ+jbdI=;
        b=BcdBxh8H2b37vK83UEh1MYyx24ut3oUrZ/yl7yYK1P5exnJw7h1+SHMj5J87i/6/D6
         qFGOv0d+d004LpFQ5RZKQIcqngDNGc2JJPHMpmobWjhQgV2hC8l6wRnACB5yXwpBt9pm
         S6D3V6z8z0ZiVOrfSwF3ZOptCkmICZU/xBtziJSQizfNXxNNo5ddyPMghzqeLrIdUA8g
         8j5QGP2VdQgalTgwM/yJKB+H2atXtLwKU9H21BpS43cMKF+GpqUvVvtLIckOqOz9nskK
         2ne2ylTWY8P2dNcrsj++w756ou5AKHLsZQ00u8olrmB1IaBr1ghWUPJ1S8cdrKlXHCzf
         r+Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009856; x=1798614656;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rMAMjSexYsaHM4dIY1GjPUe3nJXN42N2+4M5BJ+jbdI=;
        b=ZS4vEn5K6D9rBHm7NReQL2LMSoy3HlrA+o1FKeF9kHlQt126ogP0BLYHnRPE95NExx
         VAro/SKaSbYpNuRaPJkaGofUFEOW114jA73pjYmhsMkzTfpTVu6YHy0hcfjfJIp1pQg4
         HQCuYumXI/A6r7f+TA7Ws+tdP2twhYKGcqDerjYFMKIiV8ahEIz7DcLvnlonOxUz2wL/
         OZLDdlhJ5fwCiVM5oJSmojBswneSIKiUbjvf6V/23bqh31oX5UQ8HoIDoX2tfbyp/Snj
         JUn4VWEczSFlUyLZCnfBLu7Yt8OjwWOQcxmvP3KH88ucPbXaadU1OCJJ8Gv5E80DBySD
         WQmQ==
X-Forwarded-Encrypted: i=1; AL+hErGVAsO0olihMZL4JFgSgYrqEn5B75Kpndvmbazu0T16yMvNoaFf0BgHFajsC4xcv6FPlcBXUwko3A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEePrAuHPxX2R4tZcoetSVwV7zBTWfxyYZQ41OdtGSGN9vGgJ0k
	/BVqOpjnXqj8KcVIw9WXJfQKH2Qe17LSTS/n1VThT5P9MdXwzr/PtehV
X-Gm-Gg: AZFdTZdZhc9je1SpBLxQoisyolwKs2cQhH4Z4BE06kbvdFPrkALRdkSNhKSCv12zcb7
	2p+HeKVq2l7aPncDNRfPm9nwOLuQ4mNfbMIiuXoHPIdfddQDxkmdu4xw8q2/euOeVRVTr2E6fn0
	9CZ6mjGy4AqU59p/i3rUvp/1bJNufWqyGhhUUmJlg4qwbewurDKhOnWBBXkoTjiRe8DoFGDDKpB
	E5IPYPNY7spnM9ohhqImrsoYkalr1qkBJLG4m9bK7wHMTCziQYKU78wx9+qWVVYSbjuOGYATvUO
	dbyiK/3eVPn68GzgNXOxRnygx315G1UEpbMw5ynT0OjNQcuKlMRhc5Zkg+h7kxylWOeNpE0Y6OF
	FCr16PkCzavX9zK3wmw4d8k4ca2dYNwiI8oOEmi9qkSJRSjQDuRZ9vjQq62lGLo8o2NRgq0Y+R8
	u/Q8fDmx31VePkRP1mKlPT12V44j+goxMrrkhEXE+kI3LMujinjQ/iG8nkxPRZWcbanUkMp5r4l
	8H4bgkHPlUv09NdQeBYd6igWfpYTcmx3sIF2wrfG8eiQ3eGzViaMoiKmoP95pUUh0qMb3iNLO1K
	CwailxWboCQFe5eb7iO6Zbz+FESWjC2VS/yJGK3PmSpsqRxlWOv8COtCWhLIiJ3AdzTDUdMmk4N
	zRKOWtaj2CFODsIR5M77NjHz5VNl6WwFkA8Rtv+5HqWXyY3nA8U1ZEOEWqrF7VsHkU3OenQdvCW
	lZtBuQl8goXVoXnH9FWwM+pxmnizDzwzCbwrYBaIr2izxoLR8a5xn72b3P9gx4wGDTw5tv1Ejxj
	DloTZJvO+JmUYUohxLUSZG3iQ==
X-Received: by 2002:a17:90b:3b8e:b0:3b0:9a3e:bf8b with SMTP id 98e67ed59e1d1-3bbbc0e1267mr6270323a91.6.1798009856492;
        Tue, 22 Dec 2026 23:10:56 -0800 (PST)
Received: from cachyos-aura ([2401:4900:6877:cbbe:2edf:91c8:19fc:29d3])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm18588763a91.10.2026.12.22.23.10.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:10:56 -0800 (PST)
From: Navon John Lukose <navonjohnlukose@gmail.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Lukas Wunner <lukas@wunner.de>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Mario Limonciello <Mario.Limonciello@amd.com>,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] PCI/PM: Skip the suspend_noirq config save if runtime-suspended
Date: Wed, 23 Dec 2026 12:40:46 +0530
Message-ID: <20261223071046.7311-1-navonjohnlukose@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAJZ5v0jDYcCR=w3yoFtcwsHZAy4umHJ1-8gYW_Fifg+o8aeFWw@mail.gmail.com>
References: <20260923022511.24932-1-navonjohnlukose@gmail.com> <CAJZ5v0jDYcCR=w3yoFtcwsHZAy4umHJ1-8gYW_Fifg+o8aeFWw@mail.gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, Dec 2, 2026 at 4:32 PM Rafael J. Wysocki wrote:
> But if they are now allowed to runtime-suspend at least sometimes, it
> is better to simply runtime-resume them upfront during system suspend

Tested on 7.4.0 without my patch, and it works. Over three s2idle cycles
and one full hibernate, the config space of the driverless SD reader was
the same before and after, and the reader and its root port
runtime-suspended again.

The port still reaches D3hot in s2idle, and S0ix residency is the same as
with my patch (28.0-28.5 s of a 30 s sleep, three cycles each).

Tested-by: Navon John Lukose <navonjohnlukose@gmail.com>

Thanks,
Navon
