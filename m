Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796368547;
	b=GySS+h0FkY9KyOEZF6EOVndD83UASojb00nJbQ+EL4pIfEMCMP+uE9Rv9X24kbR823BL
	 9lgoSTTbLdGsrxnyH7QmMcS+SVF2nBBjdXQkVGpK6SYJnQSkcdPRXUcU/MZm0tlE4CAS8
	 3gO3HDiWmtrSUPuLRW8jn+Ps/8YYnEKgAuHF2lyYqwwvSf10o5rnncXywKRZFN3cqMeYb
	 FDTazuVfEj1hMkGPL9bEJHLEw8tWhzW6JmL1OfL+aDEvw9gfaBsJbBDgh75Z0iqSFpDB9
	 3gI0h+/D+kLzHDSaFFFUKzBUx7iP/BJWI5wLLqGgQjP1skexoADQpPJfGXoIHl15ffg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vD9J/b8fpWBtgQ3J9/xOr2318OyrLmkq918PvQF2IjU=;
	b=gpduaQb61oMfynFEp4MM9w+2H0A8bAj7Gbg9gVd3tPK0rFy0zUXDdGw6x8eCf/yUQJiK
	 TPxGllpAnDle+rz0S2Pn2bFNz8NXXfhifmdFl3UXJhJJ0hj60r43dAPvUldATZ/SPsaQx
	 xohgVrpNpvztwN6vIzPvR7nWMvYQuQJIY7Va1ijN7MIAGp0a+DTIEKTOkhwoBQP8xC3RG
	 GcGb57UACz4zADeNy1dQGOCbS8amh6FyEkueFN3orCCVZqkqMTy7tGatLNkXGJV6kmOwW
	 ZN+ecJ4CWWOjUsEQpOb+Quwp1OEfUh3nqNEAizrJ1xVW1MkcsIY1ZPIJCFiaFk0tMTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zMiV/oP4";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D07606A322
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 07:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30D07606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zMiV/oP4
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38190551625so532472eec.1
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 23:15:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796368546; x=1796973346; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vD9J/b8fpWBtgQ3J9/xOr2318OyrLmkq918PvQF2IjU=;
        b=zMiV/oP4/v6h7S1iaEMJrWvIIGLDHdSPnAjNJKmooA80kwE3uM9iGltgEady8XUskt
         MvZIVmILZ8I+o222f6a5otL11XRTvsSNcntt7+bICSQq5bUvgsGqH3I09rhqe+42bPtT
         S4D/l049fmKpfiERyOrs1JVXbA9jwyETUbhbXojvhkMTvbt6GNcUfS5ViIqZbHg2S57b
         1lZwbY6/T6slNWA6ox1kIrJ1oANKquGCjo1d/0zaZFFjUvdOBGO7itWxiFZ9vVBlAP8b
         6RuUGQlAQ0j9PZxgmdzOqTjY4GUPv8wdPWpZxc9xtKGvr4fYPjY/8jtZCVbgf5Pnw2PN
         x0MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796368546; x=1796973346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vD9J/b8fpWBtgQ3J9/xOr2318OyrLmkq918PvQF2IjU=;
        b=jUkeKT/QgX00mq07NmsK0I+VHq5Ok3NoiFJPA7KT3l/xSt8y+7vFKfknoJ2tMj0xC7
         sVeUl4z9Tvpso1WcbHzwDgg6yQpFmoLyECMXfE9twE7W57HUdWDxpvCuZMEFnfa8bc+p
         vBq1jSzbbfgiJ/yY02gvRWqKMfMDvaJcZeQSD8r9MVNXyfWQ0hAt9Oyh5+PPsfSFsni0
         PkoGKEjhR38fYDiMdK7iNqnhJZRFKB0JNTmaRSCyV7tVwS/HoEWhPAaru0qbmk3giCFF
         Gq1Zi+FuV0BwYuvYZIZ3cpHquooIYoR7xqy4AD/X5Kri0+Ww0CVcs+ys7H/aBPiad9Ne
         GBdA==
X-Forwarded-Encrypted: i=1; AL+hErElZ0YcsUtBVTeSAqyaNdtjFKlRb0fpW/RrxplUrOjthpy4WrPBDWNVYUiC+D7kN0c0K809gTQdTQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/t5ANE99R1En4zlqBNDl4mGBUrBL6j4oLRppWBi381dpjfyIOx
	5T+T2nAhDNbbyECHbqsmVrPK2w4p356EsITvjNMClP8xKpruMbHGBAeW
X-Gm-Gg: AZFdTZeOubFY1TPnZGFaJAyEKJWuE4N2lCER76WMOjASPdd3Axegi6jxkhQ2PyEb3xA
	OypPPv4ej+mzyLSFNAmJZVZyaZ4cQVz34Frm9Ew5zx6J1ipPNcmY4O2Tsb7aTfth7DHFucvMNbJ
	k9VXc1yXNhDkkul97RUfi1CEE7XMZFlrhB/qwXB2MLb/nP4D0W09IR/hPOZ3t4Kab4ml7vuNz6x
	QZb+A6C7eD/b6/xnNmDO4X/pFYiYCXxgEuR/KcU6+ibH/7m56Rg8ptKVVzrNtm0F1t40HsOncH7
	X5CM6UWSEYTj3ktujqoToydfaquTu44FdeChSHg1TESeQ3H9zavqFje/UpOSB3A25fpy84QnhXk
	Qvk1QXKxIhUzU1lnrHxmHVb5In+YXcBhcoSRjZRNskJ6ETonDwOamfSz3zHXlnoc99mCG9h3r4w
	HJ06yoAPrkGBLZrYcrwx2zg0XDrdqNIxD8omAcmZ6HOLFN/cc0/N6w3TqYfQGMggVFuoc3KF2Pz
	KdbiZQ+pw6oEYNjqqQp93J3YEj5Ict1oPZnFUQxNjVdNNBPdXBWp0FFLdV4GwMJItFz538iCQgx
	+BJYJq4DuFp94mL7/iOtNCZ45/4iyNj9Bw==
X-Received: by 2002:a05:7301:fe94:b0:36f:551:2bd5 with SMTP id 5a478bee46e88-387521ec3b9mr1290780eec.32.1796368546044;
        Thu, 03 Dec 2026 23:15:46 -0800 (PST)
Received: from fedora ([2409:40e3:543c:415:b336:a754:40be:beaa])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm6048703eec.11.2026.12.03.23.15.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:15:45 -0800 (PST)
From: Farrukh Seyer Hasan <farrukh13hasan31@gmail.com>
To: Mario Limonciello <mario.limonciello@amd.com>
Cc: Huang Rui <ray.huang@amd.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Perry Yuan <perry.yuan@amd.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Farrukh Seyer Hasan <farrukh13hasan31@gmail.com>
Subject: Re: [PATCH] cpufreq/amd-pstate: Do not cache bios_min_perf from populated CPPC_REQ
Date: Fri,  4 Dec 2026 12:45:30 +0530
Message-ID: <20261204071530.21240-1-farrukh13hasan31@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <1fbd5718-11db-42f0-89e2-6255afc3c5f4@amd.com>
References: <20261203130758.38506-1-farrukh13hasan31@gmail.com> <1fbd5718-11db-42f0-89e2-6255afc3c5f4@amd.com>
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

(Resending in plain text so this reaches the mailing lists.)

On 12/3/26 20:38, Mario Limonciello wrote:
> Can you tell me more about the actual issue that reproduced this?  Did 
> you really see a problem with warm reboots?  Or are you having a system 
> crash?  Can you give me some reproduce steps?
> 
> My knee jerk reaction was this doesn't make sense for kexec and the 
> shutdown sequence both are expecting this flow.  Sashiko seems to agree.
> 
> https://sashiko.dev/#/patchset/20261203130758.38506-1-farrukh13hasan31%40gmail.com

Hi Mario,

Sorry, you and Sashiko are right about v1. It breaks kexec because
device_shutdown() -> cpufreq_suspend() -> amd_pstate_suspend() keeps
MAX_PERF and DES_PERF non-zero, and commit 0e850278016e dropped the
check for that reason. Please drop v1.

I had not tested a cold boot before. When I checked a clean cold boot
(poweroff -> power on) on stock 7.3.6-200.fc44.x86_64 with
dyndbg="file drivers/cpufreq/amd-pstate.c +p", the issue reproduced
directly on cold boot:

Hardware: ASUS TUF Gaming A17 FA706IC (BIOS FA706IC.302, Ryzen 7 4800H)
There is no "Requested CPU Min frequency" option in BIOS.

MSR_AMD_CPPC_CAP1 (0xC00102B0): 0xffac4218
  lowest=24 (404791 KHz), lownonlin=66 (1113175 KHz),
  nominal=172 (2901000 KHz), highest=255 (4300902 KHz)

On cold boot, dmesg logs on all 16 CPUs show:
  amd_pstate: Found Requested CPU Min Frequency of 4300902KHz on CPU0

Under balanced (powersave governor, balance_performance EPP):
  scaling_min_freq: 4300902
  scaling_max_freq: 4300902
  MSR_AMD_CPPC_REQ (0xC00102B3): 0x8000ffff (max=255 min=255 des=0 epp=0x80)

Under powersave (power EPP, max capped at nominal):
  scaling_min_freq: 2901000
  scaling_max_freq: 2901000
  MSR_AMD_CPPC_REQ (0xC00102B3): 0xff00acac (max=172 min=172 des=0 epp=0xff)

Earlier I observed the 2901000 KHz clamped state while powersave was
active, which made me suspect a leftover value across reboot/crash. On
cold boot this firmware leaves MSR_AMD_CPPC_REQ at 0xffff (min=max=255),
so after 0e850278016e, msr_init_perf() latches bios_min_perf = highest_perf.

For v2, which direction would you prefer so that I can prepare and test
the patch before sending it?
1. Reject min_perf >= perf.highest_perf in msr_init_perf()
   (seems least invasive to me as it avoids touching suspend/kexec for
   lower bios_min_perf values).
2. Restore the check on other CPPC_REQ fields in msr_init_perf() and
   clear MAX_PERF/DES_PERF in amd_pstate_suspend()/offline.
3. Add a DMI quirk for FA706IC.
