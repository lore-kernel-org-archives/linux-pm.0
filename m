Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220940;
	b=MqObooJHnf5OGMddOgQKOq382w5uc+F6i+rDr0jpBo4QqtrWQ2JXhZTWIhdA1dBeE3n9
	 ERHLC7ylOxD6TUhgICWRBxJEVx1IlSCXNCB60BKthlGBK8T2Xd6U2jpv6ezVBCB388PB7
	 KtiCHQFdVxxVjP806KTyKwp8ztBZm8aBfg7oaBRSCg9Bn2xSD61TQSuHArRFb5qSM8U9X
	 cgLW3FKIysurcHm+Bk6zUhaXWqI2DWO1xQafia4rEj/sVcQt+IiKpEncLsodYs7P2UPt2
	 3I2JbcPfV7mz8e09guHoeT/Vb2bbkVR5y8c3Yi2MRtKnOrRVffK3KuzVApahM+WmppA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7rAYcjgZVV6sZsLFaiaL+fMAwe0+v1An7tp04PBAl5Y=;
	b=VfPw4qrdo2nXOf4mwkYPsm+rqeW5NEwtRH1ozE8mA5nkrS85JW1M6tuGV116mjhQlwvy
	 ctHli5/axb6lf7SbSPEFBnUf/N5A9bJL7OCZmWQwE8zSIcBzqqa9XUasrHrD1ocdigV1w
	 uRIqtMvxFXRrwK7nrRS/p1iRrJRoPUAPgJE+oDmZOXLgz77ajDV/4Rbarc4EPHgy9Lv/B
	 Z9Zk7UFYKsOL2aRN+n1d3rRjNdZArCT6Bk4KXrkiHamMAcHqAH7HR3XDrfQi53pSYi+vA
	 dDeYWv2Y9OnHBR2jFyUPdMXWWPu9P15lemMh/MS73nGFGd8iTg0gR4CUypwd7kf54Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uci.edu;
	spf=pass smtp.mailfrom=uci.edu;
	dkim=pass header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=CFUm2gZ8;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 092C8606A31D
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 04:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 092C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uci.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uci.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=CFUm2gZ8
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso705867eec.1
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 20:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uci.edu; s=google; t=1797220938; x=1797825738; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7rAYcjgZVV6sZsLFaiaL+fMAwe0+v1An7tp04PBAl5Y=;
        b=CFUm2gZ815mGITx/YVjjSLAOw70ogyOErF0cZ+rojQ3AQjj3PEG6XYkv/CNLgBeCJM
         FoW9TZAzuV5MYfjg9OX3ZVJYq944I0RdAVzyblnvZLyS2WFI/x+xGTtAc7mMB32PXkeK
         3ylQtFtGDCB0zgNQ4n7VTSTh/qnBQlpTwKMFfKCbZxgsx134tZiDdPXZbmWtaJd/tLjV
         f7iDVzT4tdkKC9JdEyZLluuPEJyxXrW9t8DlDVhvpq3Rt0CQKZGDl4aD9NnGINKmTclb
         QaZ70xdyhCqNxBgUxcAMeIIb5skzhR/Fa0N5CYrCpNvShA/f+z3rSUtdHoF2ENDrlpBn
         Rueg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797220938; x=1797825738;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7rAYcjgZVV6sZsLFaiaL+fMAwe0+v1An7tp04PBAl5Y=;
        b=SVEuaI2iEdXh1xBKCO25XuMI4230Akpe1fFEXDurpZrKbOMzahuuiY9hoNswCKHCOO
         Mw9aJHM56eErATSnFUY1D9DCsmH1KctJ4+1QS9R6cz/dXgB9xK+VsELdVok0wqg/B640
         G/2W1BN5HZozJRrutJrEFms+88a7HR3zfeh4lWxYM2PQYqAQwS3TSAZfuEF+J1ORa3ON
         6HibmTD2Jom/1xecFoCd5lTt5lvTTuzIB5w41yr4wQA/5o/4jaqRwuVsrNC7Mo4K0gHa
         4JWJtW7dH/a1A+CnxDmoVAOG/SzpJCvKjKj/KtINFyIopc3pUT/xUsdKPywDlN/BxTUP
         5bxA==
X-Gm-Message-State: AB4q+uEIrdiw9VgNT45hIoefRPybO2/4ZM44fzv4/9xchkghIrgscGBX
	e1oXHQB4cMhImkrdkpL0NreEOcnue2mBB2xrPG62lSLod+qDjnbBE8FM+gPcIT6ZnaM=
X-Gm-Gg: AZFdTZdkQYq7tSWT/hsymWpk2eeaebJw2bL/YjunEqITXReq4UkHzzqjdisnQNigyxF
	M5tehhVtRgiGBViAIch4dlkcgKn+ZAV/AHoZNfk4JXypVSAvaoXN05FwgiZfHVLgufukcGX4Scs
	RE3Lm8CEL/TPanAV7CLy1pq2hNupyuXA/o4v4zRjdWTL4tVxmLjke/bstveRIsGYK4lfk3x6xUT
	iOuDbfwv3zUbxcsadCvSezwGZxmWvbd9WB6uKSm5qMcwStLYCiEtm3ow5xnJLkdhSL0439qQJvb
	YoxrHu7uo28yfjXhvxakK2fT7qanZ8hwEATY3wn6QtrBd7k2y3XwMqPfXd7DspYc/tj4bAN+c2N
	gfKgVa+TT3bvoO4JBMdTwQGorDe2qvgV2kDI3x27dg0gPUnX0qNsySrjvGP6sMr2zHnyTsshPrN
	xY2F5mMgiWDxHdzdBlIG9eDR6Vov3xQ56JY35dG/+wvfo6+9baehWL2xOagKJaZY9OHu7AITjhO
	24r8Zddxom3C/0SqYZwDKkeOrioTFePQPWmZ4FAXWdL01xFx+6CGdsw8j3+oxiocFnPrhAhvWL4
	RqOqzbr6Kz/w4MrlIegDv+PqFXGXhefMKyqYzSj3dz+GLQiO7kP1Zt97qZMUjGSlPp10
X-Received: by 2002:a05:7301:380b:b0:386:b0ea:327d with SMTP id 5a478bee46e88-389fc8044bbmr5335117eec.5.1797220938063;
        Sun, 13 Dec 2026 20:02:18 -0800 (PST)
Received: from guest1.. (charm.ics.uci.edu. [128.195.4.118])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-389f770bd70sm21906274eec.24.2026.12.13.20.02.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:02:17 -0800 (PST)
From: Priya Bala Govindasamy <pgovind2@uci.edu>
To: rafael@kernel.org,
	viresh.kumar@linaro.org,
	ojeda@kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	nm@ti.com,
	sboyd@kernel.org,
	zhongqiu.han@oss.qualcomm.com
Cc: linux-pm@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	ardalan@uci.edu,
	zhiyunq@cs.ucr.edu,
	dzueck@uci.edu,
	pgovind2@uci.edu
Subject: [PATCH v4 0/2] rust: cpufreq: Add `Send` and `Sync` bounds for `Driver::PData`
Date: Mon, 14 Dec 2026 04:02:14 +0000
Message-Id: <20261214040216.288458-1-pgovind2@uci.edu>
X-Mailer: git-send-email 2.34.1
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

Dear Linux kernel maintainers,

We are developing a tool called FerroLens to detect potential unsound
behavior in Rust code in the Linux kernel. The tool internally uses an
LLM to detect bugs. We then perform manual analysis to verify these
reports. FerroLens reported the following bug in rust/kernel/cpufreq.rs:

`Driver::PData` can be moved between threads and shared across them, but
it is not required to be `Send` or `Sync`. This is a soundness issue and
no known failure is currently triggered by any in-tree users.

Patch 2 adds `Send` and `Sync` bounds to `Driver::PData`.
Patch 1 first removes an unused `CpumaskVar` field from the `PData` used
in rcpufreq_dt, so the driver still builds once the bounds are added.

---
Changes since v3:
 - revert removal of `mask.copy(policy.cpus())` in `init()` of rcpufreq_dt (patch 1).

Changes since v2:
 - Split the rcpufreq_dt change into its own patch (patch 1).
 - v3 removed copy `mask.copy(policy.cpus())` in `init()` of rcpufreq_dt.

Changes since v1:
 - Add `Send` and `Sync` bounds for `Driver::PData` instead of just `Send`.
 - Implement `Sync` for `FreqTable`.

Link to v3: https://lore.kernel.org/all/20261208233328.213037-1-pgovind2@uci.edu/
Link to v2: https://lore.kernel.org/all/20261204010823.10596-1-pgovind2@uci.edu/
Link to v1: https://lore.kernel.org/all/10e19c83b81a221cfe2f01b3756e530b9742bf84.1796073594.git.pgovind2@uci.edu/

Priya Bala Govindasamy (2):
  rust: rcpufreq_dt: Remove unused `CpumaskVar` from `CPUFreqDTDevice`
  rust: cpufreq: Add `Send` and `Sync` bounds for `Driver::PData`

 drivers/cpufreq/rcpufreq_dt.rs |  2 --
 rust/kernel/cpufreq.rs         | 10 +++++++---
 rust/kernel/opp.rs             |  9 +++++++++
 3 files changed, 16 insertions(+), 5 deletions(-)


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.34.1

