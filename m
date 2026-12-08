Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796726822;
	b=FkhDRla1vk/r+L8Vyu+wHi8c/vESqwsfBjihuYKGR1ee1D5WrqFvwJv6jsWuY+dzh5cI
	 c4ZEd/JxLYaUDBz6S0jhET4v8aH8N8Qn3mrH/FpPmNtdno8ouLBICnWp2VPRR6/E5zRwQ
	 hu9zQvW1sT8cNx93LqeTN9pmM1+kPCwKwtQtiM233iAoUTlrvVmGMkdiKqd6M+8ZZFM14
	 Bck3UnNNwNtA3Pp66LIWCABgN6GuIhcKFrBvMtG4ai4PHeTiuodZsYq9NcEKqqR8magiB
	 /em5zgFZF4Th9keekF+jLnhupMBsP+jP/kJQdrhSPoYKAumcfiXi13q20kgrm3+RT0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726822;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=lf8jVK7VbpGo8F9kL6L/C+g/jQo3HVbi6lT02erqiCQ=;
	b=gMnCvX5js5lryHOivRFMAgdSxW05MpzdjGqYF/kV7wNrtVcvRmu0h+AfaS35UA95LYwf
	 rrhpvXIi7v9hXS1YvYR+QXJPL4bA6BBzQ6UaySvmVqC6Mq1wE5mV+LjHZlb4ZUkBuJis3
	 YsqQdlZrW580E4Vq17LxB8x1iaALJcsWj5ZwHNypjOvWb3GRx8SnL4ettMw2LuJM3Pj7u
	 10+BOp3iX+grw7jm/kh3fQi1JD/H3dklv+oLd1jmHRKOAsx4UVQECo0BK0+ICw7WmB2t0
	 kk5FBv9ZhLlfuofsArSWZhz4x8TBhgve6fCgz8OWBH/Qzb4R+3lMnqibBAkLlCdHQJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dpIGfP8h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B594606A31D;
	Tue,  8 Dec 2026 10:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dpIGfP8h
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796726822;
	b=xd3WO9iYCbXjPt18dZpP67DHUrgKiOZUBVzdNqE97Hqku108XPWrOauCNZOVQB4DzvOG
	 0rLJ7eOvGGBU6ILIIDtJ1LvRTAMMXq2gORB7pnxCimoIWoobNtX5CQMGvEWJS4kPFOihx
	 +JDD23A2nFkeoHanvQAQvQzH/TKihE1JYqA9RqHXdVz93nIiyqgX8gnjAgDQqoSIzhYHB
	 a5ZN71RaBAo5uEk/IdAZdhII4wdXcgI0OPT0RJdT4zR+kF0TmnFPnT2B3nZHCeEGnQnKz
	 yF0SwCVoioyMNuN1q1Xj9wpx5+gIsJ8V+mUl+25nwaSXNa9t1rq3hlQ1TpJoHeXE86w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796726822;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=lf8jVK7VbpGo8F9kL6L/C+g/jQo3HVbi6lT02erqiCQ=;
	b=Q3iJGhe+Hrs2UyXsQj8XD1WnDFm3vQgd57yygVdIFxl8EfgbSlm8b0kGTZSvAYst7Kt0
	 Oyxvf34NztZWdyqhpA6TnvQkjeHCzopiz00RvYYP7eRQxXUn98VNCx4uslUmm26kI0z2t
	 9GCBstzMfKNp0ljFSR55d0P/zoTwgga/Zoq4gE//x1si0P1lx4ccMgjNX98QxXMP4qmBz
	 61AdMkgCkhOfOO0bRs+xVciKN2DreTv92RaYWLjRG8LFNx4L7NDAUOS5HfKRHiqgIU4U2
	 oqBpRXqFBK38q6IrUsXAROX8WQ84xaeXJ6yIPHLsi3xaOGGRch7ZXyNHrwtvIyzRFQg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6F8A51F0092B;
	Tue,  8 Dec 2026 10:47:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796726822;
	bh=lf8jVK7VbpGo8F9kL6L/C+g/jQo3HVbi6lT02erqiCQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=dpIGfP8hK4ew7e9PnT9T2bgFN2MM3ONcwaG/9ElUuMiNmycip89uHidcDoCQxBsk3
	 8GmlRk7DE59LZoNfsvOSty56Y3dPDDbFAD49qZbeooQ4VDr5RthGXCICdMIh9eUFlG
	 +PuhaDTz5OLMlgq7oJUWIrlFcpRZvYNjuA6MBG0GS1/VZgR6DR5HEZ0jctQTWoEhSY
	 qo/cXztmMFZ1KxjqeFD0XYM8ZJ1+a3LStQQh7v023cvldnG27fXdDAumuKnycEi3ck
	 RLbiot+WmTZ1h6c32sOfqsSBZGaVyzGsGilcfKi2T82auxNxyGtS5WVYPYJmnvAxj6
	 Oob62lFowQ62w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DECBD512AC;
	Tue,  8 Dec 2026 10:47:00 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Subject: [PATCH v6 0/7] pmdomain: rockchip: Add RK3572 power domains
Date: Tue, 08 Dec 2026 18:46:56 +0800
Message-Id: <20261208-add-board-ok3572-c-pmdomain-v6-0-600a5260268d@qq.com>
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
X-B4-Tracking: v=1; b=H4sIACDgF2sC/33P3U7DMAwF4FeZck1Q7Pys5Yr3QLtIY4cF1GZrR
 zU09d1Jh4BWQr08kv0d+yYG7hMP4ml3Ez2PaUi5K8E97EQ4+u6VZaKSBSp0oFBLTySb7HuS+V3
 bPcogTy3l1qdOYlRIHkBXjkURTj3HdL3rL4fvPHw0bxwuMzlPHNNwyf3nvX6Eee6nCf9rGkEqq
 RoVqbJeA/Pz+fwYcitmfcTl/valIxZoXxORQa4xwArSS8htQ3qGFDkwpKnGNWT+IFBmGzIFAht
 i1Vjv2NYryC4gqLYhW6AIPtZQ/jPa/ELTNH0BbQ/0vvABAAA=
X-Change-ID: 20261023-add-board-ok3572-c-pmdomain-2f02da11386e
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Elaine Zhang <zhangqing@rock-chips.com>, Ulf Hansson <ulfh@kernel.org>, 
 Lina Iyer <lina.iyer@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Cunhao Lu <1579567540@qq.com>, 
 Finley Xiao <finley.xiao@rock-chips.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796726818; l=5975;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=EuQ0gwptj+ZYucT/oxLqdA3/TnB0X31hKNuFeyhmpDg=;
 b=ovGHVc71E1431ov8s8TVAmC8U323RaP3oqWyRGrrbBNj7Sb5M/ytFyHpHRuK24eUux/Ha6wff
 3nJH7+B4iqmB8wsNZc/zBpXSXO10us+YdmLdFH/+55yKv5YsLdsC5aK
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
Reply-To: 1579567540@qq.com

This is one of the subsystem submissions for RK3572 support.

This series adds the RK3572 power-controller binding and power IDs,
followed by support for the 13 domains outside the NPU power tree. It
includes system GRF firmware shift-ready checks and genpd startup
protection for boot-enabled IMG, VOP, VOP_PRE and VO.

The RK3572 SoC has eight CPU cores: two Cortex-A73 cores and six
Cortex-A53 cores. It also integrates an Arm Mali-G310V2 MC1 GPU.
The OK3572-C board provides two Gigabit Ethernet ports, three USB3 Type-A
ports, a Type-C dual-role port, eMMC, microSD, and UART.

Testing was performed with Debian 13 minimal and Linux 7.4-rc2 on the
OK3572-C with the FET3572-C module. Shared peripheral tests were run with
the system booted from SD, while eMMC validation covered the complete
boot chain.

Passed functionality:

- SD and eMMC complete the firmware, kernel, and root filesystem
  boot chain.
- UART console works at 1500000 baud.
- SD read/write and data persistence checks pass.
- All eight CPUs start; CPU frequency scaling and hotplug checks pass.
- Both Ethernet ports obtain IPv4 addresses and pass bidirectional file
  transfers.
- All three Type-A ports pass USB2 and USB3 enumeration, data transfers,
  and reconnect persistence checks.
- Type-C host and device modes pass in both plug orientations. Physical
  reconnects correctly select the expected device, host, and device roles
  in sequence.

Stability:

- Repeated cold and software reboots complete on SD and eMMC without
  data integrity failures or power-domain transition failures.
- A combined CPU, memory, network, SD, and USB3 stress test completes
  without a crash, lockup, CPU offline event, or thermal shutdown.
- Ethernet error and drop counters do not increase during bidirectional
  network tests.

Power-domain validation:

- On OK3572-C, 10 domains completed 1,030 runtime-PM cycles. The tests
  verified startup-protection release.
- Eight return-value injections on OK3572-C after successful operations
  checked idle-exit and firmware-readiness rollback, original errors
  and saved QoS. Retries succeeded after removing injection.
- 124 host model cases using the driver and genpd pass ASan and UBSan.
- Host fault injection covered normal power-on and late ON after a
  polling timeout across all 13 supported domains. Retries completed
  idle exit, shift-ready checks and QoS restore where applicable.

Untested hardware and paths:

- NPU
- PCIe
- GPU, video output, and audio
- CPU rates above 1.2 GHz and voltage scaling
- Other low-speed external interfaces

Some files in this series are derived from the Forlinx OK3572-C BSP
Alpha1. Thanks to Forlinx for their support.
Thanks also to Rockchip's David Wu, Elaine Zhang, Finley Xiao, Frank
Wang, William Wu, and Ye Zhang for providing the driver source files.

AI assistance:

- Codex / DeepSeek V4.1 Flash were used for:
  - Reviewing and adjusting code style to follow community conventions
  - Automating tests
  - Collecting data

Signed-off-by: Cunhao Lu <1579567540@qq.com>
---
Changes in v6:
- Limit driver support to the 13 non-NPU domains.
- Fix retries after late power-on or a failed power-on rollback.
- Handle genpd initialization failures in a separate patch.
- Move PMU register handling changes into preparatory patches.
- Link to v5:
  https://patch.msgid.link/20261118-add-board-ok3572-c-pmdomain-v5-0-f1af919dd434@qq.com

Changes in v5:
- Rebase onto the next branch of Ulf Hansson's linux-pm.git tree.
- Link to v4:
  https://patch.msgid.link/20261104-add-board-ok3572-c-pmdomain-v4-0-15cf8b5a6e59@qq.com

Changes in v4:
- Drop generic pending-state tracking and power-off recovery; reuse the
  separate power-on rollback fix for firmware readiness errors.
- Support all 14 domains, including NPU voltage-domain control and
  cleanup after failed transitions.
- Retain boot-enabled IMG, VOP, VOP_PRE and VO domains until sync_state.
- Use firmware shift-ready naming for the GRF status.
- Build ungate write masks with unsigned arithmetic.
- Link to v3:
  https://patch.msgid.link/20261026-add-board-ok3572-c-pmdomain-v3-0-70d614d3d921@qq.com

Changes in v3:
- Track incomplete shutdowns to preserve QoS and complete firmware updates.
- Preserve pending memory resets across shutdown and cancel unfinished
  power-on requests.
- Attempt to restore the domain after power-off errors, while preserving
  the original error returned to genpd.
- Link to v2:
  https://patch.msgid.link/20261023-add-board-ok3572-c-pmdomain-v2-0-79ddd42e92c1@qq.com

Changes in v2:
- Split the original RK3572 support series by subsystem.
- Track low-level power-on and restoration separately. Retain unfinished
  memory resets across retries, avoid repeating completed resets, and
  preserve QoS snapshots when shutting down after a failed power-on.
- Link to v1:
  https://patch.msgid.link/20261022-add-board-ok3572-c-v1-0-0b0fd85a31ee@qq.com

---
Raw dmesg: see v2 cover letter.

---
Cunhao Lu (6):
      pmdomain: rockchip: Use an unsigned clock-ungate mask
      pmdomain: rockchip: Allow per-domain idle and ACK status offsets
      pmdomain: rockchip: Allow a per-domain clock-ungate bank
      pmdomain: rockchip: Support active-low power-chain status
      pmdomain: rockchip: Handle pm_genpd_init() failures
      pmdomain: rockchip: Add RK3572 power domains

Finley Xiao (1):
      dt-bindings: power: rockchip: Add RK3572 power domains

 .../bindings/power/rockchip,power-controller.yaml  |  17 ++
 drivers/pmdomain/rockchip/pm-domains.c             | 196 +++++++++++++++++++--
 .../power/rockchip,rk3572-power-controller.h       |  30 ++++
 3 files changed, 225 insertions(+), 18 deletions(-)
---
base-commit: 9aeeb28253aa839ce5baf64a8b00160a30df670a
change-id: 20261023-add-board-ok3572-c-pmdomain-2f02da11386e

Best regards,
--  
Cunhao Lu <1579567540@qq.com>


