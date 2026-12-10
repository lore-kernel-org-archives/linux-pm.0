Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906635;
	b=eKmF3wNPf+vn5rgr905I758ldoO69ltxo8k+JONsejQ0RthCi8qUK4ctz3gi/rkMabI3
	 VmOR4CQXKWQLtkcSL8N2gCF+riq9TFa1y28P1CAhrUN6XAZQtn3D8ZO+7s+vr4zMCCws2
	 mmRx4DnhdZH+a0bd8Y/wwq2MrnB4gDbqmCDRrApRZ05xK9wqANdMoyVxzA7Yi837voK59
	 bNFYGVed3lpzEE21jzpyuosLfpsnmTfa0Uk08ymiQygnIWntazwkQjUCu3rmUqNuiHmb3
	 ySLEJBJrHecaP84lUoIj4SQnlNMWj89I1io9Q/WTnoU4LC97C63QPH0eixz7Uzd/IMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Reply-To:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=5f0gfeqVCwMNLOJ+s4nJE2npplEYJFZrWyqbN2t7A80=;
	b=kKSapj/3YMWM2cKvHq0gBAPPVRODdbX95bFQPG1LS4vCzH+CDQIXGmLMDwEKy6hseRys
	 fYGUVNjToWLRz8km9rQ1lY0jNdq+cdL41B3LWLOg8Zwr2y94nv8oaacTD8w06Z/g51Cbz
	 Wg+OBOujIrLCSh8XnzdyZOw9M6fiXbqGlau5slZvy5PbEzTbX8MMcfjnaHL3/LQalkw56
	 9guW0lmrJ9BABA0QsJ4NTwyuW+s3OwA9HSGbUKwh8ivWpS18m3f+mSMrvM/8poY459eG3
	 9p9cPqmo5UvxcpdzAK8J7xQn+7I25BvoQmgy8IoxdfjcgdAOxvLo0C16NLwVMVqE9Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fH2GPh3x;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1FFD606A31D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 12:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1FFD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fH2GPh3x
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4d6981c67so15004857b3.1
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 04:43:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906634; x=1797511434; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:reply-to:user-agent:mime-version:date:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5f0gfeqVCwMNLOJ+s4nJE2npplEYJFZrWyqbN2t7A80=;
        b=fH2GPh3xFGT2Xrxt8C9U1zAtVclg0ueNHNGuBKAp+lXX+pD66HiOx2pF6aqYjt2KDb
         aj5O1PlYb5KA3XdfPo1yQUKErQ9Bo1juN1fMIvrnv+fuYicaYth59D6a6Jy9eCQhdi+6
         2f/wj1qceSciT3h32cg49kKRogdUR4ikDoKlrKV70lL99EsQHE3gURjvHRrk4XSfSYa3
         fQRH+ncGT/lXLVvDLqqC7o/3C+kZyaT2Yoknes7HDgqNr0pQdsW/8RLRptjyXFuMbI1e
         5suH7iBTvw6orByEJvqpI/skYCllD6r8kOkbJf9jZCLEbr/6QT38xuxtY8r33+va6GeT
         PpqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906634; x=1797511434;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:reply-to:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5f0gfeqVCwMNLOJ+s4nJE2npplEYJFZrWyqbN2t7A80=;
        b=pgmFrEivwD3qz7Xg5ViLwO3EODltxjcL/jpUpGk7XrbHeDc/2tmuBNH9oFcxY3pSl4
         Omueo2dcMwYObA5Kpzi3pLqeJ3x4VBleY7gbD77qA4/veydT4nOG7d+oI2jEh8iNNClm
         AVrlPiSsVmAU8BQKDzoNpfvR1L8z6sIT1d3DbXii/p0NAcg3gSVUcTWxOU8Wc3knfH2P
         hQu/ZGoYhFht2bp6K/K0fCEg4uZb++FfFDienskTCBgQaz9KfgHiWjeWiUUvWcSSVOCg
         4CvqYn4MIFGIza0KgZdcOM32ruCP+RzZHhdtw6hJqqsq3GN/pqHxy60xiHJq1F4GJ6kH
         ZQDw==
X-Gm-Message-State: APuU4Z8Ptl1a7zuOn8ZsPA4yPvJ9652g4Yb/QOsSgMVDPKx1bk+8X331
	tfM3IAWX2cJcNQVwwcgU/cv8BjsoavYB+S+O4eK339+HAAg5C7rTZw/w
X-Gm-Gg: AZFdTZe72jiF6FG8cpsONi3HqEPRd4qhOhrY9Q9ooYx1e4303WdpBg1CXyxKlWelOvX
	BCw/bjtD9/rfFu7WdtN0t6FfdgY23V/iZnv6JMPUzwOrDPeYrwXBJAOTr03KEJQ8QzdIArHGq2G
	fFPGndFI8UZRqSFYx58C8SviUdV8FWZaHoEU+qskfnlaPXPEaxnAJSAqbCgzCfkn7Xg09lmbLKc
	vpoxKbnm4uJLav1TGThZPHmnas1sgZgGBrNWgxy6xsvi+6wadV/FkVi9GjG2xUlIsxYjGo9Tak9
	TYqROwBKPUQzHYbOblH44F/9wIkTAec6xXPnQxzftF0Mb7mzoGG0cI17lEUpGq2e0Cx/Vx+mLnf
	B2ZCVDhEys4GGdG0v9mN/bX0DOYzy2er9blPkeNWPDWzZBOPP38TsFjerHwQHhD9/6AdYcyS/7k
	B/zRcnydayjGR9Lowzolrvt0STJCB9ewhj41K9GFA6zg7CkOp+TRQzypUCbtyoPFbe1b9HqKEgt
	YuezfYZfjJBT6vHLEcuYoou7aLqv+SIMaA+ZogHpLsVmBZrrqQ9WjHVM/7mHxGRRZZeJc/fuzSp
	1R99tMYkOpNr39kV7QzqqVHG8yQZ9yt9pJ0LoS6nTKiav0OvKcJuDMUtwbLySmK8mMWq
X-Received: by 2002:a05:690c:28b:b0:8b3:4122:f464 with SMTP id 00721157ae682-8b735ba75acmr32229147b3.55.1796906633838;
        Thu, 10 Dec 2026 04:43:53 -0800 (PST)
Received: from [192.168.35.163] ([218.50.238.131])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366bf82csm23676537b3.30.2026.12.10.04.43.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:43:53 -0800 (PST)
Message-ID: <9b41acfd-7e41-4327-b7b3-62c9db484feb@gmail.com>
Date: Thu, 10 Dec 2026 21:43:50 +0900
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Reply-To: chanwoo@kernel.org
Content-Language: ko
To: rafael@kernel.org
Cc: "open list:MEMORY FREQUENCY SCALING DRIVERS FOR NVIDIA TEGRA"
 <linux-pm@vger.kernel.org>, open list <linux-kernel@vger.kernel.org>,
 Chanwoo Choi <cw00.choi@samsung.com>, Chanwoo Choi <cw00.choi@samsung.com>,
 Kyungmin Park <kyungmin.park@samsung.com>
From: Chanwoo Choi <cwchoi00@gmail.com>
Subject: [GIT PULL] devfreq next for 7.5
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Dear Rafael,

This is devfreq-next pull request. I add detailed description of
this pull request on the following tag. Please pull devfreq with
following updates.

Best Regards,
Chanwoo Choi


The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/chanwoo/linux.git tags/devfreq-next-for-7.5

for you to fetch changes up to e7c25197980f6edcf38a8167996eb4626a0a5c0d:

  PM / devfreq: Add more details to the get_cur_freq() comment (2026-11-27 16:57:22 +0900)


----------------------------------------------------------------
Update devfreq next for v7.5

Detailed description for this pull request:
- Fix governor handling when the device has no current governor on devfreq.c
 : Fix NULL pointer dereference in devfreq_add_governor() when a governor
   is registered again after the governor used by a device was removed
 : Fix available_governors_show() and governor_store() which returned
   -EINVAL when the device has no current governor
 : Return -ENOENT instead of -EINVAL on governor_show() when no governor
   is set

- Fix frequency handling on devfreq.c
 : Keep the frequency from before the suspend transition as resume_freq
   so that the device resumes at the frequency from before suspend
 : Fall back to previous_freq when ->get_cur_freq() fails on
   devfreq_set_target() so that an uninitialized value isn't passed
   to the transition notifiers
 : Add more details (unit, return value and @freq_table) to the comment
   of ->get_cur_freq() on devfreq.h

- Fix memory leak in userspace_init() when sysfs_create_group() fails
  on governor_userspace.c

- Use trace_call__##name() at guarded tracepoint call site on devfreq.c

- Add RK3576 support and fix issues on rockchip-dfi devfreq-event driver
 : Add RK3576 support which uses the newer DDRMON controller (v0x40)
 : Move the variant constants and register offsets to per-variant
   const structs and prepare support for v4 DDRMON
 : Use bulk clock APIs and make RK3588 use its per-channel pclks
   with keeping the old device trees working
 : Fix missing clk_disable_unprepare() on error path, drop the incorrect
   double shift of LP5 bank mode and initialize dmc_count structs
 : Add PERF_PMU_CAP_NO_INTERRUPT capability to the perf pmu

- Update rockchip,dfi dt-binding document
 : Add rk3576 compatible and add the per-channel clocks to rk3588

- Clean up devfreq drivers
 : Convert rk3399_dmc.c and sun8i-a33-mbus.c to DEFINE_SIMPLE_DEV_PM_OPS()
 : Use %pe to print error pointers on imx-bus.c and imx8m-ddrc.c
 : Remove redundant dev_err() after devm_request_threaded_irq()
   on tegra30-devfreq.c

----------------------------------------------------------------
Anas Iqbal (1):
      PM / devfreq: event: rockchip-dfi: Fix missing clk_disable_unprepare() on error

Arun Iyengar (1):
      PM / devfreq: Resume at the frequency from before suspend

Bean Huo (2):
      PM / devfreq: Fall back to previous_freq when get_cur_freq() fails
      PM / devfreq: Add more details to the get_cur_freq() comment

Malaya Kumar Rout (1):
      PM / devfreq: userspace: Fix memory leak in userspace_init()

Nicolas Frattaroli (6):
      dt-bindings: devfreq: event: rockchip,dfi: add clocks to rk3588
      dt-bindings: devfreq: event: rockchip,dfi: add rk3576
      PM / devfreq: rockchip-dfi: move to per-variant const structs
      PM / devfreq: rockchip-dfi: add NO_INTERRUPT perf capability
      PM / devfreq: rockchip-dfi: use bulk clock APIs
      PM / devfreq: rockchip-dfi: make RK3588 use its clocks

Pan Chuang (1):
      PM / devfreq: tegra30: Remove redundant dev_err()

Sebastian Reichel (5):
      PM / devfreq: rockchip-dfi: drop incorrect shift of LP5 bank mode
      PM / devfreq: rockchip-dfi: initialize dmc_count structs
      PM / devfreq: rockchip-dfi: move register offsets to variant struct
      PM / devfreq: rockchip-dfi: prepare support for v4 DDRMON
      PM / devfreq: rockchip-dfi: add RK3576 support

Sumeet Pawnikar (1):
      PM / devfreq: Use %pe to print error pointers symbolically

Triet Hoang (1):
      PM / devfreq: Convert to DEFINE_SIMPLE_DEV_PM_OPS()

Vineeth Pillai (1):
      PM / devfreq: Use trace_call__##name() at guarded tracepoint call sites

Yaxiong Tian (4):
      PM / devfreq: Fix possible null pointer issue in devfreq_add_governor()
      PM / devfreq: Fix available_governors_show() when no governor is set
      PM / devfreq: Optimize error return value of governor_show()
      PM / devfreq: Fix governor_store() failing when device has no current governor

 .../bindings/devfreq/event/rockchip,dfi.yaml       |  89 +++++-
 drivers/devfreq/devfreq.c                          |  68 ++---
 drivers/devfreq/event/rockchip-dfi.c               | 299 +++++++++++++++------
 drivers/devfreq/governor_userspace.c               |  13 +-
 drivers/devfreq/imx-bus.c                          |   4 +-
 drivers/devfreq/imx8m-ddrc.c                       |   3 +-
 drivers/devfreq/rk3399_dmc.c                       |   8 +-
 drivers/devfreq/sun8i-a33-mbus.c                   |   8 +-
 drivers/devfreq/tegra30-devfreq.c                  |   4 +-
 include/linux/devfreq.h                            |   7 +-
 10 files changed, 338 insertions(+), 165 deletions(-)
