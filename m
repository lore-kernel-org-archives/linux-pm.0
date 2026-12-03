Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310887;
	b=mURpjeTg+cOFOBpfExeGXREO+c1qyGBhsn69Kg7GdwuT+vDsM9Sq6hBY5x8RhZmmfPE3
	 uAQbLnknVtljAvcOK9mOoXV7jYB0ciHUucf4RiXEtCZ5uHygzTUB0euhqaSddlERcws45
	 W/efS9m2njzSK8NCDd2bdinHwdVILmw2UKX7wZ3mQPzd5ZjZ7QWAOblnGvAADFPWmrGNA
	 Kn2HUwiT4Shhk+PArwNoGTpqkaWVr7bmI0hSLtcC9nXyEtQ4BVLVRp6sxukNKLeVhlMlU
	 kh8KY+KUTap5nqkwiE0TyyQLYy8j8BiYrEjzHc9zJ4FB/4PrsJIihCH5yZbB5aiSI5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310887;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=Z/kgr5hPgBdPxK4dKHdInv/D6xyisddrmfWjFNDpMTo=;
	b=AO7ujB+78i/07YOuPuHnf+lRS/3MNB/pJYRmW+b3YA6cvn9TT2G8wn+YQM8sUy5OHeQZ
	 djnCGa9qbK6Yo6ztBo8y4HUgCrfcSM7uSS94bxLm3xpS3kv8RudkgwOYA6EzpF1x9bQpB
	 W7sA+VYB2cDhtDhvscFo3xBDNkzij+UjwsHVtCJLiIJAFwV/3cKZFsmsT5KIvtlyZ5a2L
	 PKqvoIscPtuhtmn60xj1bz1lmwLXtFRxmZtJYvTISZy1amu3s50RMGiDttApsZGGRXCas
	 ttIeE9MMhquEDkJrtDmR0d5Vr4JvrNDp/252m4VEfWuyB4QHni0+KJuIsl7Qs0nh7SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E0QI7eNI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 967BE606A32D;
	Thu,  3 Dec 2026 15:14:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E0QI7eNI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B45921F000C1;
	Thu,  3 Dec 2026 15:14:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310887;
	bh=Z/kgr5hPgBdPxK4dKHdInv/D6xyisddrmfWjFNDpMTo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=E0QI7eNI0c1WsiS4GXsmnBthMiK0JZf04SKDXwSGkC/9hhTnZex5grtyaFvy6SUcR
	 ennIRKbEqIFMj+dj7IL7Bb0EvTTpZ3JEUDkfwnxSlKXTZ4vh3CfQJa7Mv10U89UBmP
	 ezlnzGCJxTwNsklGrq7errT+TtAw5AUqjr54iLqDQygD0K9x8cVBPWcKtJyI5WtVDM
	 /Q7sU6RdSOC99Xl3gaW7J0l3fV3Hi4EAP/V8mWusytS9QuR9G0UR0GFZUUxX6mGlGZ
	 xcC45WV38xgZW8JM380Zp8viapcSKFkq9jPuvsF9E6vJE3khEwElkQPL7S6u8/wTzq
	 VHcrbbw7o7gsA==
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 0/4] Fix long-standing issues in legacy exynos-cpuidle
 driver
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 Ingo Molnar <mingo@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Peter Zijlstra <peterz@infradead.org>
In-Reply-To: <20261202121441.1707512-1-m.szyprowski@samsung.com>
References: <CGME20261202121618eucas1p2d1f36e8de70cfab72cea9ce1171d8939@eucas1p2.samsung.com>
 <20261202121441.1707512-1-m.szyprowski@samsung.com>
Date: Thu, 03 Dec 2026 16:14:41 +0100
Message-Id: <179631088120.143244.7683291099266424970.b4-review@b4>
X-Mailer: b4 0.17-dev

> Hi All,
> 
> I had some spare LLM tokens to burn, so I decided to investigate the
> long-standing issues in the legacy Exynos CPU-idle code. This patchset
> is a result of that. Most issues were related to the Exynos AFTR (ARM
> Off, Top Running) handling. They lead to random memory corruption,
> crashes and RCU warnings on Exynos3250, Exynos4210, Exynos4212/4412 and
> Exynos5250 based boards. They show up mainly in CPU-idle stress tests,
> in CPU hotplug tests and after a system suspend/resume cycle.
> 
> Patch #1 fixes the coupled AFTR mode (Exynos3250 and Exynos4210). There
> CPU1 was powered down while its data cache and SMP coherency were still
> enabled, so dirty cache lines migrated to it were lost.
> 
> Patch #2 restores the ARM_CORE_OPTION registers of the secondary CPUs after
> system suspend on Exynos4210. Without this the coupled AFTR mode stops
> working after resume.
> 
> Patch #3 fixes the non-coupled AFTR mode (Exynos4212, Exynos4412 and
> Exynos5250). Checking num_online_cpus() is not enough to know that the
> other cores are really powered down during CPU hotplug, so the patch checks
> their power state in the PMU before entering AFTR.
> 
> Patch #4 fixes the 'RCU not watching' warnings. These have been triggered
> since cpu_pm_enter()/cpu_pm_exit() stopped handling RCU on their own. The
> patch marks the AFTR states with CPUIDLE_FLAG_RCU_IDLE and calls
> ct_cpuidle_enter()/ct_cpuidle_exit() only around cpu_suspend().
> 
> The patches are ordered to ease backporting to the stable kernels.
> Patches #1-#3 fix issues that go back to v4.x and don't depend on the
> RCU idle rework, so they apply to all the maintained stable trees. Patch
> #4 fixes an issue introduced in v6.3, so it comes last and is needed
> only in v6.3+ trees.
> 

Unless I missed something, patch #4 is independent of the rest, so
should not be squashed here as it will go via separate tree.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
