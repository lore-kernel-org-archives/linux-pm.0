Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798340724;
	b=ZvVgMXQZWs4Ka4gC4LWwPY285pHpyGBm94YAJ/Lf3S32TQqWIjqMN58mEa9vaNbilRLx
	 JxEVAYz8pBbtxtrvnwT14jEmMx5l9bOduMPU85fwUabnTgVf1zVlX6LbKMgfy7cZ4Aokp
	 BS6y8zBV0k1rYzf3a6I/xsHzjBHC1dwwWwm6t9wBEYHsio0DgyMZQ1Twar3+wgQfsLwMM
	 UI5rFzubDbDVBuLsd2BwTKeZR7UZ2PQFLNH5SH1NfZZwXX9EiqWeJLRotuc4pcYB9VfJt
	 tibdSMuTUvfS3fHxf/G112bBjihGpjtDfR3GoNKQvcikapelA04WLKYmiaKM7bvwsxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798340724;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=9lk11tRzCY9UouLXSdElpOHWS7s2sodBPlyJ9Cbl374=;
	b=jO60uy2B1s0YaMbw7ymPMJdFym0pOpf9gAOkwXamtXjH4x1RznmzAJ0XFD/AlMFesS7r
	 45KMJx8FIzdfISN5oR23YoUj4YxO5/iAGsxrFh4H3Gs2TRwvJYIVe10StAKM8RfgFxdWt
	 rnt594axBquNlsHwPcRj4jy9h6mqTDXBLk/hqLfkOeYX0zipm43Y9jdg9LWj4hTrx6iCW
	 3H3F2qgmHtW50/C6wl9AyORPIM4ZnEqCeG0t8H39qrD1WoY0veFi5dAt4DsG45OMW5Tn1
	 dimt1Of2FD+KvU/8248Mv1LwajMyTJbGXw2TWg0AqpRVX7XWz4ARB2+CU2CxfVhxVBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SmNnnGTn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B496E606A31F;
	Sun, 27 Dec 2026 03:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SmNnnGTn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798340724;
	b=Nllz3VbRzkY4TtbsdkNyK30PCwPniGxTBymKG/NtT1husBl1+x/yh1C/arlZ2aRlQmzI
	 FXAuWQNnUbGaSdlz5KgmK+FcH7s64bWmArRyrFsypaXYV//07bt2VBRJwx0Z0N/LVtNPo
	 MIHtW4gn/sEBpErFueZNP0K3CX+a3COjJWffG0rCJ63cTr9KCs5mebD3ZntN+vmVRWAeV
	 6BgTXYHDMTawTkQFErNRnLXRon31AHoa4ysx22uTttakI1wFyjma0TqmQBmNEBnu4mj7O
	 jf7iD0dvUoHWgu5/pzdEGQcx4R4U3mbQpPcLAn3HVG9jPlfXf1OAGnwcrEN5AO55HGw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798340724;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=9lk11tRzCY9UouLXSdElpOHWS7s2sodBPlyJ9Cbl374=;
	b=KKp25V2S2vC56rKTsUQ/gsFJ/MLNXEgqDOVJ/SjOO8yv6R6TyBzBMO4XuO+H9JfJ6lIX
	 3ptf9P24GCqFUULK9MbW3fAjg1Jcf+HYuOxAsn9T4JM+qxs1auTdknZWECbhRPvdOEWbN
	 hELzdrwDKxX8HKKn1XysfMF+i/dqc02T/qJKCLEbXshoHA0p3XOYfo/amP7QgivzTtNsI
	 4wb8hFVdiYaf6STpgVIbemo7iBDXheQRLWWROXqKkXntc2rBuwG2Ff8tOQe2fUwA7ivM+
	 5/fXVbhkA5DPvuFEgL9mz0pmT0KqdWcD80JZkJ98diC4WUJ4b6q1ryRgP/B4jPWfIQw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B70001F000DA;
	Sun, 27 Dec 2026 03:05:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798340724;
	bh=9lk11tRzCY9UouLXSdElpOHWS7s2sodBPlyJ9Cbl374=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=SmNnnGTnOaNyY6aJXmHDMQmpcEVgcL/b7c6347crUnE+2ayfB0j3mv1ClvvnG7s94
	 FrUtMuwrPveE/P6rF0YlbQeJRBQw3LKHlfRMd9splcizzWhVM/x/Rbi8DF08bz2e5F
	 3r4xMYfsp7VnV1XQfYDVg8BQkLOdsrp4t6BF9JdYXBeOZy9XwKjfs4/8N2LmUI1Eku
	 +/NtUY14PB6iwWcwTf5Aa37xRE2CJbzIxTUAotkl7JpKLFKjS4gP/usbcmdJ1dsjbs
	 qJyG7Bxwcp78k5gCm/aKbYmn1jblCPUbFOJFYqAhiqIzvHozMQt4ClsPn9pDF9ix4v
	 27CZErz4B8OYg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1928157EF3;
	Sun, 27 Dec 2026 03:05:23 +0000 (UTC)
From: Aaron Kling via B4 Relay <devnull+webgeek1234.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] thermal: tegra: Add Tegra210B01 Support
Date: Sat, 26 Dec 2026 21:05:21 -0600
Message-Id: <20261226-t210b01-thermal-v2-0-83203ec6dd89@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/2XNTQqDMBBA4auEWZuSmWoirnqP4iKNow74RyLSI
 rl7qdtu3+J7JySOwgkadULkQ5KsCzSKCgVh9MvAWjpoFJAhaxyWeic0L4N6HznOftJEjm3oO6p
 cCYWCLXIv70t8toWCUdK+xs81OPBXLwsN1n/WgRq177Fype1q6++PYfYy3cI6Q5tz/gLmdnwmr
 gAAAA==
X-Change-ID: 20260714-t210b01-thermal-227e6cfd2574
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>
Cc: linux-pm@vger.kernel.org, linux-tegra@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Mikko Perttunen <mperttunen@nvidia.com>, 
 Aaron Kling <webgeek1234@gmail.com>, 
 Srikar Srimath Tirumala <srikars@nvidia.com>, 
 Eugene Vernik <crimsonslayer76@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798340722; l=841;
 i=webgeek1234@gmail.com; s=20250217; h=from:subject:message-id;
 bh=R9wI7TdvuEEngbeoyfO6hlc4NUP2bhfuKVpYPafbpKo=;
 b=4RBpuI/vkTYJhrSjjT5XWOxYj6KKUwak4uDNlI4Cc85BKx8Hj1ACmqlBBe1yBtQ63VRbh5zLY
 6OQNFJE/edfDtAP00rTo2bvU2Pmb8aBoaJvv3rdEBjCjdIfC9AuWWQ4
X-Developer-Key: i=webgeek1234@gmail.com; a=ed25519;
 pk=TQwd6q26txw7bkK7B8qtI/kcAohZc7bHHGSD7domdrU=
X-Endpoint-Received: by B4 Relay for webgeek1234@gmail.com/20250217 with
 auth_id=342
X-Original-From: Aaron Kling <webgeek1234@gmail.com>
Reply-To: webgeek1234@gmail.com

There are a few hardware differences compared to the original Tegra210.

---
Changes in v2:
- Fix missing detail in initial patch commit message
- Add patch to handle a mis-sized array on the new variant
- Link to v1: https://lore.kernel.org/r/20261018-t210b01-thermal-v1-1-af15746d86a3@gmail.com

---
Aaron Kling (2):
      thermal: tegra: Account for missing sensor types
      thermal: tegra: Add Tegra210B01 Support

 drivers/thermal/tegra/soctherm.c          |   6 +-
 drivers/thermal/tegra/soctherm.h          |   1 +
 drivers/thermal/tegra/tegra210-soctherm.c | 133 ++++++++++++++++++++++++++++++
 3 files changed, 139 insertions(+), 1 deletion(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20260714-t210b01-thermal-227e6cfd2574

Best regards,
-- 
Aaron Kling <webgeek1234@gmail.com>


