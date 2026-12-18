Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638026;
	b=irvccq+Bp+awfFQXgPWL2iyOr03no+vCWiqwDcqDrxVOnsuHjr+bBn5TSy1ICZyIb8Td
	 HuwoROLYco0QhulfVO3tEqKMsjZUUmNdG+CjztNlqljpvpc6fGrY/MXpFK4jzrRhqRdzo
	 193LkMfwsqdrdgILuj1aNp7joBi9I4AN85XT1Bccz5AJpjV1SkyplNwmYfmo7IBAM5vlh
	 Ayod+z9TBpg48OfjZWSfblr9F452H0XwTxfUmp6mQsB4J58tIJou/Cmp8LwenHJWGLeU9
	 3mj696yB0mui+vN1QiKokxldmu7ZiJ2vh3ne/G/SuQGAvsqTZgXCCIJHoNLXPjzt0Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638026;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=5RkWXz8SZDf3D7TQsfopB9fvBBS+1R4dGW3hk+ebPco=;
	b=zgbfY41tE9eItpMpRIzLQ4cc4wb9+0s5/TtDIPR3LnkFoKZg5Kx8zLxsMG6lqHNowkX8
	 aAOvei1d8aZRc1bg4X0hhffL6DXyXqBLuancF2FYsHZ0q9hO2xU4YVFerstaN23nhTGae
	 SVbqo9RSLIctrHKG2wdM1GYfrpcoEKFPLW8/i8Th9Mgk1/N1QF/M+M/JuqUQbbRkppJ42
	 hMbQT13Kk0owRwQ2Q86PaXw5wgsWsZn8eAAFRc/RkbMBDCSAtLawCOxOPr53IhK+UemwT
	 z9fcJHVOcxJx/jNyKEJZgoTioQiiIsPu23ITVpFLzjDBBtuGiAy6XQ1ar5Ipiqfsw+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbhgLvwE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D94D2606A32D
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:53:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbhgLvwE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B531D1F000DE
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:53:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797638026;
	bh=5RkWXz8SZDf3D7TQsfopB9fvBBS+1R4dGW3hk+ebPco=;
	h=From:Date:Subject:To:Cc;
	b=MbhgLvwEyc7aL3Tl+qlsRSdoUikPb8l1ahuzdhI2lqLQLG0iYTiiCqdjNYM1Rde+I
	 WLlEwSEcMDs5TSKeZAZ3cm7F1sKQGEmm2G8ywx6s3sqWqmW5vPBzu6cxVdBy846PqS
	 6jrsTjFJu0jOZ7MIGUR+LjRMz7UbwLcrGHXpzYF23rkm/urjNoML+J9uJ40pBqHrHT
	 xMI2lUVK7InZmm10wqRTZvKQ6tCNXKHRa9rwcrEVU9REvqOoLWlPq56uLQ4TSx9sph
	 WqXH8n++fHM9gGnxImAj5zAXyatsj0kGq39Nr0hQA123C+nvOn/xIs2Wn50h0Je3nU
	 ESBPHCtLv9VfQ==
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-7db1bb9523aso946239137.0
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:53:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFqKQQ09zYuDLy9ryhEsidz1Dnf+vJgGtDruPVNLBRYDehOhNEuk527CAPPaAUeve9+wg2brlO60w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEFxwP5b7UuSfIZt4F4cDtNxxV2MF7ughwCQe9M5X7/wVaAT0TN
	DVtmnMuleCuzTv88H3PDZl4Mxb7oP9+HxG0YaccDRXiU9HiQG/AWoUMVLCI5hJhZcF2KOg3B6gt
	UUccjXtKySBSfZX7vV5D6MJ5JbeGuzPk=
X-Received: by 2002:a05:6102:8097:b0:7db:1742:e21b with SMTP id
 ada2fe7eead31-7dd8adea1c8mr500157137.4.1797638025954; Fri, 18 Dec 2026
 15:53:45 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Sat, 19 Dec 2026 00:53:31 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hQEQhDRP4M4R0nwSqaGn=5aSZwUT1TwjCQ7M83pcYckA@mail.gmail.com>
X-Gm-Features: Aa3M54rmkvt7OfZ_D_OKjxt6g4GTD-m-MlqvK9rUKgUKo7SjHWZIGdo49H5n5ls
Message-ID: <CAJZ5v0hQEQhDRP4M4R0nwSqaGn=5aSZwUT1TwjCQ7M83pcYckA@mail.gmail.com>
Subject: [GIT PULL] Platform profile support update for 7.5-rc1
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: ACPI Devel Maling List <linux-acpi@vger.kernel.org>, Linux PM <linux-pm@vger.kernel.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Mario Limonciello <superm1@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Linus,

This is sent early because I will be mostly offline for the next two
weeks.

Please pull from the tag

 git://git.kernel.org/pub/scm/linux/kernel/git/rafael/linux-pm.git \
 platform-profile-7.5-rc1

with top-most commit 1be80f776a832fd2ae441b81bf0b2724a4587eb2

 platform profile: Restrict the core prompt to COMPILE_TEST

on top of commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb

 Linux 7.4-rc2

to receive a platform profile interface update for 7.5-rc1.

The platform profile interface allows user space to pass its preferences
regarding the general platform behavior to the platform firmware.
Multiple providers of platform profile choices may be present at the
same time and each of them is expected to register a platform profile
class device allowing user space to choose a specific platform profile
in the given category (for example, "powersave" vs "balanced" vs
"performance" or "silent" vs "loud" etc.).

To begin with, there was a single platform profile interface under
/sys/firmware/acpi/, but it turned out to be insufficient because it
only allowed one set of choices to be provided and that was not
flexible enough for different use cases.  That interface is still
present and it attempts to aggregate the choices coming from different
providers, but in some cases the aggregation is tricky and some
providers needed to add special "compatibility" values to their
platform profile choices to make it work at least roughly.

Moreover, there is a plan to use platform profile providers on
platforms without ACPI where the legacy aggregate interface under
/sys/firmware/acpi/ won't make sense.

Accordingly, this update from Daniel Lezcano moves the common platform
profile support code out of the ACPI subsystem and makes the legacy
ACPI aggregate platform profile interface optional.  It also updates
the documentation to reflect the interface changes.

This material had a merge conflict in linux-next with the drivers-x86
tree:

https://lore.kernel.org/lkml/avtYzidDS9_4b9QU@sirena.org.uk/

Thanks!


---------------

Daniel Lezcano (5):
      platform profile: Extract the core from ACPI
      platform profile: Complete class notifications and registration cleanup
      platform profile: Document firmware-independent profile selection
      platform profile: Make legacy ACPI aggregate interface optional
      platform profile: Restrict the core prompt to COMPILE_TEST

---------------

 .../{testing => obsolete}/sysfs-platform_profile   |  12 ++
 .../ABI/testing/sysfs-class-platform-profile       |   2 +-
 .../userspace-api/sysfs-platform_profile.rst       |  55 ++++++++--
 MAINTAINERS                                        |   5 +
 drivers/acpi/Kconfig                               |   3 -
 drivers/acpi/Makefile                              |   1 -
 drivers/cpufreq/Kconfig.x86                        |   2 +-
 drivers/platform/Kconfig                           |  35 ++++++
 drivers/platform/Makefile                          |   2 +
 drivers/platform/profile/Makefile                  |   5 +
 drivers/platform/profile/acpi.c                    |  15 +++
 .../platform_profile.c => platform/profile/core.c} | 122 +++++++++++++++++----
 drivers/platform/profile/profile.h                 |  17 +++
 drivers/platform/surface/Kconfig                   |   6 +-
 drivers/platform/x86/Kconfig                       |  10 +-
 drivers/platform/x86/amd/pmf/Kconfig               |   2 +-
 drivers/platform/x86/dell/Kconfig                  |   4 +-
 drivers/platform/x86/hp/Kconfig                    |   2 +-
 drivers/platform/x86/lenovo/Kconfig                |   6 +-
 drivers/thermal/intel/int340x_thermal/Kconfig      |   2 +-
 include/linux/platform_profile.h                   |   3 +
 21 files changed, 255 insertions(+), 56 deletions(-)
