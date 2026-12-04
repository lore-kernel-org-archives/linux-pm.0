Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421672;
	b=U0iyagltz5HSOVqWe/qxG4spqhFFBrR0DDIv9vVn/+yLLWtr1uXav0K+OxHqRhX0gJUF
	 b0cVp2icFCdztRWj02kKxRzMA8LVapmA5s+8ftrwEVS8SQtZS9+RaYfDj/3lS9r03tFTt
	 bSIGEThyVOIQJrTNAlk/VF/7TTRNws0c4s/AqAyWvFxJwWHyzyvXL09Gx3zOgZeiVAuap
	 s8Bq1VSX5344uWVdzYKpLVPkzOhdkR2uC2sdV50gqQPxliMVw6IR9CwCvK9eaurpxXBC+
	 YlRyjQlaGNAL5isqEfSQ4KKZyfp2uygjgdah1k9lQ3jyLf9Vlf38/cLooL383sEbwrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421672;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:To:Cc:From:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=ojwLOaKxwXsguu73aU+TGLTa3GaAclvSkQnrwMu9zuU=;
	b=WQ3Z37urVkfzUmPYRpELaP7s58KJknItxABCIh2GjTGOYC5Ixy5zQuyaP8YnFyrlh5tI
	 /Bn7u7iaLCErOTr02Ec0ZhjAGfnMHQMuYbMqBxPsNJQeZQO2O3r2il95gA+Oo945VGITM
	 PFp9BzUh0NoWWvbVtN2HPYFbH/MfnWgs0Bh7uJwQEMm/OWIuhJiAH/kNvpk4rFMi0vwZM
	 BEEkneqPzmQfN8OHlOmPwM99KkKfumCR/xcXl0Oh9QnyPBOEky5cLsF4ij3N+HwNuxvy5
	 UOXzGz8Fg5HjsaUdTrqQNYsbyzOmkJRK9+DHoipYEwraZWzxxYqefSvDieUC5aWt6Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YWJfGFJG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B19C2606A322
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 22:01:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YWJfGFJG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AD3E1F00936;
	Fri,  4 Dec 2026 22:01:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796421672;
	bh=ojwLOaKxwXsguu73aU+TGLTa3GaAclvSkQnrwMu9zuU=;
	h=Date:To:Cc:From:Subject;
	b=YWJfGFJGkRAH5rruV+aBkN6Vzs9ytiXOq2b9G5CS8nKf3Qidb3RJzV/9ZO9mz+gSM
	 bG/u91T+5NDwqiliRr7E1fao1SdmpGQgIIRP2SThddBDaDgqCT9p5Usid1jnys0dt8
	 8pwjcnvD1IWMKI2m5ZCpDfBY3YGDsBu0r8j4L7HbEFySE40oOPv/RnBkrDj3U3LFMr
	 Hyn4ypc8Q2W24f7SxVo1JhDVl0o63QHX/x8mi82GEFYBpdqWB2bDY0nm6QjnP3VGmj
	 LaaPOmIx6mDRPk+q1f5LjCE/BA4zyQm2I+eZ8Lv84FIrlIsNPjxFHvt6RiC0DCiloP
	 s5X0x2KCIYjqg==
Message-ID: <363d96f0-ab6e-4434-9745-577882f23726@kernel.org>
Date: Fri, 4 Dec 2026 16:01:11 -0600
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
Content-Language: en-US
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: "open list:CPU FREQUENCY SCALING FRAMEWORK" <linux-pm@vger.kernel.org>
From: Mario Limonciello <superm1@kernel.org>
Subject: [GIT PULL] amd-pstate changes for 7.5 (2026/12/14)
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:

   Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  
ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/superm1/linux.git 
tags/amd-pstate-v7.5-2026-12-04

for you to fetch changes up to 320d3b0a3b950c87c555333965895bb368b0bc06:

   cpufreq: amd-pstate: Preserve names for aliased EPP values 
(2026-11-30 07:55:30 -0600)

----------------------------------------------------------------
amd-pstate changes for 7.5 (2026/12/14)

- EPP handling: preserve named EPP preference names for aliased values 
(Zen6),
   restore original EPP state in the unit test, fix shmem_get_epp() 
extracting
   the wrong bits, and require exact mode string matches.
- Limit/perf consistency: snapshot policy limits when updating min/max, 
clamp
   desired perf on resume, keep minimum requests within policy limits, fix a
   frequency unit mismatch in init, and guard a NULL deref in 
amd_prefcore_param().

----------------------------------------------------------------
Christian Loehle (2):
       cpufreq/amd-pstate: Keep minimum requests within policy limits
       cpufreq/amd-pstate: Clamp desired perf on resume

Mario Limonciello (7):
       cpufreq: amd-pstate: Fix NULL dereference in amd_prefcore_param()
       cpufreq/amd-pstate: Fix EPP extraction in shmem_get_epp()
       cpufreq/amd-pstate: Fix unit mismatch in amd_pstate_init_freq()
       cpufreq: amd-pstate: Require exact mode string match
       cpufreq/amd-pstate-ut: Restore EPP state at end of 
amd_pstate_ut_epp()
       cpufreq/amd-pstate: Snapshot policy limits in 
amd_pstate_update_min_max_limit()
       cpufreq: amd-pstate: Preserve names for aliased EPP values

  drivers/cpufreq/amd-pstate-ut.c | 63 
++++++++++++++++++++++++++++++++-------------------------------
  drivers/cpufreq/amd-pstate.c    | 59 
+++++++++++++++++++++++++++++++++++++++--------------------
  drivers/cpufreq/amd-pstate.h    |  4 ++--
  3 files changed, 73 insertions(+), 53 deletions(-)
