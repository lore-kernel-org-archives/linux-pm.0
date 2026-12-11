Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969693;
	b=EU0/iZ8MjSEuU35FG2FRpFsnWZR9XNHfdwPjzVQwVsRIgIqyHZqwA2vXQ1tMeb5K0FJa
	 1vSp68XiO4fcq5GhQ8cbibrwGgRiRjUclaHhfJ+FAZ6T7SYC9vx0eYqf76/dBzfZub6ZM
	 yfQMcqB0ucg/S9MicGz84oel5YJA2nuNi5Z5ESPNRQu7koW4Qn7PPjLTi5kS4zcZZc0fD
	 kyzi9DeTtvrLr87RHDfkWDpfevmN1ENzbTPwF9JVTVi8Al/mSjlBbQLetBCUt259pJo4q
	 5VEYhEU276z5kD6URpW13nRzTxDoDbjDUGgdFMLrUIN5Cjm7KzSjdvJPf1dbjg1EbVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Ay0OmhA1C5bSiLXhASo1rt70t5QljTfu4vb+ur+g27M=;
	b=QPUiFb88T2+AUYZ19nVC+XfngdKSmWPsSkE6xVGP1ForxTBldh7pmcX8YGau4M74uIWa
	 NyKQPs+v7nfXPNgq9mOipeg3qG1c0beBSWvmITDXEUe+bY3bf/zNt8irYtoPS7N/+HyPc
	 OqShQRYbyMn3CdKA7Vr6RhuZobaeMGbTfKNG3zgqhuWEM1EVckQMHEKVuQ/GnvofFdwEJ
	 SWuTIIGUmMv/VKrHfxWrqOYaxtA+ru3yscV8zZlODRZBmxihqUdcHY4i/arkOpAQ/AFSl
	 4gUwX81Wx4/30Pd9uEpQs0lSBxIFbVmN+zRjeTDXLKtItsdmectRoIk3lugnsyCIF4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l4HOYCak;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B70F8606A6A1
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 06:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B70F8606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l4HOYCak
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso343856a12.0
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 22:14:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969692; x=1797574492; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ay0OmhA1C5bSiLXhASo1rt70t5QljTfu4vb+ur+g27M=;
        b=l4HOYCakJiml+51X8qpmn+APJZTzl7tc0T4BGmN6jspRAv4pXVf70dtk94Q3cDksgt
         GNjUq1N0vQhI/rvCMpI94Z6kd9goIC5w5HYTxkj+2cWpmuUpLb9cS9zFfIaCdikFEm81
         0k7PDgj00N0dFpwIeCkjk86V47shtS+DYleTdGIA/Op5ftS7EQfWZamIK5qp2yvpwJAi
         s5D6z+R0qXXgnR6mbH7WuRh+4E0hGn4+74Z8MnH2/OHF+94HyZcj8jgv5NxNTKoozM//
         /x8IFRC4OxGfHPG2W01sg+KgTJ7ejRgbT0BKUUaCXt3Y4ofqOX5noas7c4Yru2Lkt3+9
         5ekQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969692; x=1797574492;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ay0OmhA1C5bSiLXhASo1rt70t5QljTfu4vb+ur+g27M=;
        b=pJsi4Nix0jj+C6J3bkMEZTHmzi0m3hYnmNlzecz53yzdsNzh/o6cHQPfZ/JA5NNURT
         5E1ZSyU01zeuvJVkoiWvqGc4OlrqbSeFPjt8MlRl0sONm5CynYue8Q80wOCvuDJNKMFO
         4fKAVy2rBQyktZxQZ3LcOMwhMHmaLFJqsfElW/rhhOi7/SjTJHGDDTv6Lql/vsMB4uin
         pZjOub/oXcMT7ZApDYuRyOQta78l7mv/xpFQVOuK0aNdW00nYUd26lCtG7ILIKNcbDA/
         AVsshQyG6m/lZhlnZ5ziJfeUsZq/XWpnc48UhwLtHIolYGrhWT6EoLZD1TepDJie2D0A
         WLkQ==
X-Forwarded-Encrypted: i=1; AL+hErGECwpBiL8TxRcdYCGuqsQ8vJLsCG7zQ4GJWdQ198vW2HV3SIkrinHyh2vXkphL71sKr6pn3KfX7Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z+HnSYpD2Vxft5TSXMG1ylA7fVJmzlXScj2tQNnF2Idn5DoRLH8
	6f3S1HrsxBenCM+VET9RJGS/KhX4kXBlzFqWuGmsJc6BJC+CU0AxQwB+
X-Gm-Gg: AZFdTZemUR+g8P11I9MBw0gtq9QXXKPNJGgWovwJ3O9Ih9RkKRZJWyGoDcy3Lm/cP/G
	vbpFcpPMCaoxaEbWCcOTVXm47NqAIl8xHaZUnWLndDJKuIkcF3oIR9VBnDvYluYOx1no9jzqo0D
	4UUC0p5+DJv4lSPzqRW5+oo2jx2FXZgqe7xeX7EdDu8k6XEF1fmldQ1OAAn6RVWMVY9AKnT6efZ
	Dr8GLEgQXEz+Gt1DjSntvNju4aBg0Q2oglLMHC7+18jyawrriWSbSzG0skwDnwAPAM1U85OBwOW
	/8+CBCfGEbKXlKhU2dh0hFE+L0OfTXQq9StHAS349ZAAhAYAzmBRVPXwBH5GY6WquxDDN2Xg4BS
	1ivjJq2gfZ9lV7bupFKSUXkPVMOIs6b3JyX9m4FM+OacgDMCfYghTtXt64yUHILV4gTtdYar+m5
	lPAajnNP3uAktcnp1ZoSfMwgrxtIa1U3ooB661rn4jNiDrst/1KpLYbu71UZ1nwrmRQ1aGrJufp
	g/m71DUucnGh2rsLQtMd+IOt/JnAstrcZBcQIs+cEFOx6xc8NLteuyIGqJXtoFvKELiWDctX+2K
	D8jSekRIlzuk40xeGfHgN/ydZ3T0UUOyxSQtLSRi+4+xQEtCyRssDRWJaLuP61K2xwzAe+ppY+T
	umqixAZDhCY1EFn/C8up5P06nn8Qzmd40bY4=
X-Received: by 2002:a05:6a20:734b:b0:3d3:ae40:51e6 with SMTP id adf61e73a8af0-41f31673f3bmr1601893637.26.1796969691978;
        Thu, 10 Dec 2026 22:14:51 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c8b55esm721300a12.22.2026.12.10.22.14.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:14:51 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: ulfh@kernel.org, rafael@kernel.org, daniel.lezcano@linaro.org,
 christian.loehle@arm.com, krzk@kernel.org, linux-pm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v3] cpuidle: psci: Skip Gaokun3 cluster power-down in s2idle
In-Reply-To:
 <CAPx+jO-14ZagX-mjrR26nnxmVT33gk1z_Pq_e8n_QofNWrmPag@mail.gmail.com>
References:
 <CA+m4KrBkbTK9CrQXQ5Oci0LoSJ+LisLhnRh8qj5dh=zDkOUSLw@mail.gmail.com>
 <CAPx+jO-14ZagX-mjrR26nnxmVT33gk1z_Pq_e8n_QofNWrmPag@mail.gmail.com>
Date: Fri, 11 Dec 2026 15:14:47 +0900
Message-ID: <179696968787.51584.15403150573113214875@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Ulf,

With the cluster idle state enabled, pressing the power button to wake
the machine brought up the boot menu. After Linux started, its boot ID
had changed. The previous boot's journal shows "PM: suspend entry
(s2idle)" and no corresponding suspend exit.

I compared two runs on the GK-W7X (firmware 2.18) with the same kernel
Image and initramfs, no RTC alarm, and about 30 seconds between the
two power-button presses. With the original DTB I saw the boot menu as
described above. With only the cluster idle-state reference removed
from the DTB, the login screen came back and the boot ID was unchanged.

In a separate instrumented run I kept the cluster state in the DT.
CPU 6 selected 0x4100c344, and the diagnostic code substituted
0x40000004 just before the PSCI CPU_SUSPEND call. The Linux suspend
path returned 0, the journal recorded suspend exit, and a power-button
wake brought back the login screen in the same boot.

This narrows the trigger to the cluster-state request path. In the
failed run I have no surviving trace of the argument passed to PSCI
or of wake delivery, so I cannot tell where the reset occurred.
Attributing the failure to firmware in the v3 comment was too strong.

Best regards,
Lee Youngjoon
