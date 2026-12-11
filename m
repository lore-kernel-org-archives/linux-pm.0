Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003911;
	b=mu3LlmFXrlGnRtq8Rt2/IuiamU/2jd/lbtrxl1MIV4E/8JiQFjVyl3568apPocwe0A52
	 QXRJ0UfcPXSat7/tZvLy/XP6fcRsDYxY2rmugGq5QrUr9+czR/sc87N+UlJrgxcPmnX/f
	 HKfuhnb9H+7Ui+qt6XMnRlRrMdb25/YKqV5x58gtHVp9Hb+E6BGejkkTQHwFGL5g/LRQl
	 vlg9tiG5AL2YjDCWk/xFtX+ubxITRf/yjPYzAvmEKYiBWmZ0y+C6mFVKh3edq6ONaenRp
	 1/1hdM2VstCod/2gSMJbvwJRjV7/ME94soPnC7ELfNHElrZvhjk8CLUWmlrK57Y3Afg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003911;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=J46PPegR4mVpgAQrANFUPvg/KXdBmoT6jLa0iH2ULjo=;
	b=C3AqbO0HOzNj/BCj9TSVpXyK/I0o4Os+CK3n0slFbL3v8JH0FQuNmXGKEamXhTxRtHvk
	 OcU7ZAjeu/JlZAPtnngYgWKusexPR/JHpIZsBUDcbKVLK9P/zFhjChCikXAkDcenwzY8M
	 AxkBZT2Z2uGv7wWtilf1MhPY7Ow/vtTt/h1u2gJ3nLKNR1vZ5h9rNpgVpBxbVfrD9XPpY
	 jxbnWZDZSsxNnIX0VLu0W+MtpZux195EEAiNL8UKecgAHpPIqb/4rYrQgmE6KGoKRcCiH
	 1WVxr7pGkbItAx8RG3Gq4nalmVcyLLSdSsF95oD0f3g/OnCnwZQghEwJoH7BnT73f5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Sp4KYsr/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2865606A327
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sp4KYsr/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86EA81F01565
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:45:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003910;
	bh=J46PPegR4mVpgAQrANFUPvg/KXdBmoT6jLa0iH2ULjo=;
	h=From:Date:Subject:To:Cc;
	b=Sp4KYsr/K0fXh1EK2w7/ULPjeWMloql0JkoCCtTuB2Zyz8L9Bb/+mm/O8vhDPOg+z
	 XOZhhIcpW/vn61HoE/NX63j+hz6iLTJjFlhvISV7RdXqgvbua8b6cVaTZ3GWsmWeyA
	 oWqC1G1IK+DOkUgxu+uO0f6mzyvE+u0LKmmMMOE99h+le0O3qLVDSAFRlfz6D+NOSN
	 bkUXM+fkUnAYLjlCuvzRalYBvNZ9THPfQKxHFlYH6l91Uh8gflh3e0U26P/Se+msc3
	 /hvD4TlsaPYjVepRhHh3YEuVW0/BC/BbLZDG8CFn+vGL1YZod7wwUPZs+8zg0HToW2
	 lYO0jDf5pPz9g==
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c3959a7dd4so510634e87.2
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 07:45:10 -0800 (PST)
X-Gm-Message-State: AB4q+uHu2538aLHXGzj7brdG6RH3tYBzgBPpqy4vTNjC9HLoRxLhck2v
	eObf2IPXC70QgviI+ZiuFCMLBMn9duMftoFx00MYnGrVJi0+zNXZDcMGd99c/m7aizQCzGFtcqF
	W2Adpo7smJ1C2rrU10orvxTIcI2WL9tE=
X-Received: by 2002:a05:6512:3a82:b0:5c1:4e2d:58ea with SMTP id
 2adb3069b0e04-5c5055c31e0mr647866e87.53.1797003908992; Fri, 11 Dec 2026
 07:45:08 -0800 (PST)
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
Date: Fri, 11 Dec 2026 16:44:56 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hbH6Xs3vANWrbsvHUsvWy-Xq_f3rcQEiF8GWnnqAtoUg@mail.gmail.com>
X-Gm-Features: Aa3M54oOOH_X-p5CNszI6Jfa-pV19WCgIsCKa369aFPR1FuDgacxYC2iYL2FKr4
Message-ID: <CAJZ5v0hbH6Xs3vANWrbsvHUsvWy-Xq_f3rcQEiF8GWnnqAtoUg@mail.gmail.com>
Subject: [GIT PULL] Thermal control fixes for 7.4-rc7
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Linux PM <linux-pm@vger.kernel.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, Lukasz Luba <lukasz.luba@arm.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Linus,

Please pull from the tag

 git://git.kernel.org/pub/scm/linux/kernel/git/rafael/linux-pm.git \
 thermal-7.4-rc7

with top-most commit 8a578fc474fc74d3934a67ecbaaf81e22b2554f4

 thermal: intel: hfi: Guard against uninitialised hfi_instance on
allocation failure

on top of commit fe6ff8d5d675c01793b9f051d16055dd4aa75244

 Linux 7.4-rc5

to receive thermal control fixes for 7.4-rc7.

These fix 3 issues found by Sashiko in Intel thermal drivers:

 - Pass byte size to alloc_pages_exact() and free_pages_exact() in the
   Intel HFI thermal driver to avoid out-of-bounds accesses (Lee Jones)

 - Prevent intel_hfi_process_event() and hfi_syscore_resume() from
   dereferencing NULL or operating on uninitialised locks if memory
   allocation fails during driver initialization (Lee Jones)

 - Clean up ODVP attributes after unregistering thermal zone in the
   int3400 thermal driver to prevent a possible use-after-free in
   odvp_show() if sysfs attributes are accessed during thermal zone
   removal (Lee Jones)

Thanks!


---------------

Lee Jones (3):
      thermal: intel: hfi: Pass byte size to alloc_pages_exact() and
free_pages_exact()
      thermal: int3400: Clean up ODVP attributes after unregistering
thermal zone
      thermal: intel: hfi: Guard against uninitialised hfi_instance on
allocation failure

---------------

 .../intel/int340x_thermal/int3400_thermal.c        |  3 +--
 drivers/thermal/intel/intel_hfi.c                  | 27 ++++++++++++++--------
 2 files changed, 18 insertions(+), 12 deletions(-)
