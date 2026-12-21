Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797859658;
	b=OajCL2iTFt0FOwM2XwUaea0iI49G9rQinmYE5DQsUvqmJk5iPpHae8hEy7iDDS2224uq
	 bAumVg5zNZDU6OsF21CASD7GVun+LtpCGYjIdlvxlAzfp4DPqsjrcd9Ndkg9b+a+o1z7N
	 Sw65AOq/YkKuseqOnnHrZDYembNTpH/7efOPD2Edb4kRBP8mOU9Q4Uz5DLcsABbYKHAjA
	 W/uSosvb+AjmuUamXQiftoAi2SFGFtifHu7r2YpCl967IeK9g++nKSOh4i5qult6sXTmq
	 BcFLF+tCKDM68cWj7TvqDf/gZl2/Kiy+jbLsPkOsZCZzI+jDXsK7UyVFaHH6hs3yAJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859658;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=FrQB96pNquYMx2ciILqw59D9KSDbDDI709VCpMbzU8I=;
	b=y9NfsRq3AIZgyQ1GR3IL9dfPyEXLMRP+6+FRH7halmc/302agROKRANn6Nr09+4dT8VB
	 T83HZWm8d/KevVK6GHidl1StJNVvwQFU+SeopP+7RND+bNfdy5qzO1DlGHmZbeZ6m5+AN
	 v3rAnKkZQo95wQ1kW5N0izmUF1JFirtAj4pWAXgwPMv6IH97RN1VbkeFd4FU5bgS8rNIE
	 2mrEvZhGKdNagrSXclN2+Lt0uHFyiNC7qcbEjJJwl8mwD8KeuTPw9zzsspVhRdj09TxhS
	 bDmOBKX+EbLrIW9dYKu+o7xLaBv7/F/Camt9qYkCroLPZ6tIc2WF3uaVbPfT44tV78w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dxfcd4lO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC9AF60A381C;
	Mon, 21 Dec 2026 13:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dxfcd4lO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797859658;
	b=FJFxYu3zkfq7/vjRafWpM2juWL/p53W63uXIv1jr41Kncp8V9snytZO++ch3LhUjAk+l
	 Zv85UVa4dXZSAG2o06kMqlS3HnOE+hit0kH6cgj02s9dEZbDVojuHRvP25+I8d38rnnb4
	 2v8PNFb2HJbMKmAdoQUp0l036lqJHGA+Y6omC3ClRNsCFSUfL31smihVmPu5sep9GiSHN
	 LPUtn7wD7ldhSRA1ZVNzR/yRFh0xih5KXd1jZJNnP1VEYnK/P3tZQ1Uv6Vq0kMO4wEpEV
	 +fEzWbuRHZAOmL/gzWQfzzAZZgrwPYf2MTXCYfDknnBzlDFvNA0OUhqQoq6Ak8vYSrg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797859658;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=FrQB96pNquYMx2ciILqw59D9KSDbDDI709VCpMbzU8I=;
	b=QuF8rHks1Fx2QSxiH2zLXg0sFbVkm2tzWC5R3IcT+p+7wu7fJ15BTZhYlQ9M//I8LCyK
	 lGwalVjaAGpULmXRrE2N0Ha4jpUZo3K9tfhhhlK0GQ2MSpct7CQfrhU/0aQ679xnzy4WO
	 v00rQ+HLON6VnMcwelNP0BnoODZW5l0eGxN47pF0uR0ph2A1jXekqUEFxVSChIfRYhu94
	 9ztU7TweRguRqePKa0EXom5ous5QFCcdFut8zVnqZek1940etXOv8eZNlhM7nkQkPdUv2
	 WuuVs7mTbKjLamuCnuZLhMgyhSt13TzXNnYabC9Pfrf6EIE0bEKDoUlMUE69H7rR1tA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DBB4D1F01553;
	Mon, 21 Dec 2026 13:27:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859658;
	bh=FrQB96pNquYMx2ciILqw59D9KSDbDDI709VCpMbzU8I=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Dxfcd4lOWzJ9BT+8RwGCOJ2pqJWHEgXW8xsiTl2WCE/5rtCGAp1KNWDbxwK4sda+X
	 DKYHG9pIEMBbjicJSJtYelz0zg/FdxxTPBSkxvYL6qxr7xVn2dJ5Yg7qw2XsQUsDWf
	 iTCTnObVLU2TvQub3WQUhnnMsZZuWNM87o+UqcbWWOcmvefCG+dKUi+5lKhXsB/Iat
	 +3GCof7Pg+4EgxkR/umdbY+TJ+VfUMwpxzMWaKYxMeTi+LDNJReGZ/9EvAn0WLvtqt
	 YfIDCzOtwm4vEfcG4jOa4e0h5gHOgkQA9bMbdtyVEIiGQ/fWdRRMIEdaNwdeZlKn2E
	 Rgkpqn8B/ePIg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6B95B5628D;
	Mon, 21 Dec 2026 13:27:37 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH v3 0/2] power: supply: Add Maxim MAX77843 wired charger
 support
Date: Mon, 21 Dec 2026 13:27:36 +0000
Message-Id: <20261221-power-supply-max77843-charger-v3-0-eb4a87daa112@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XPTW7DIBAF4KtYrEvFn4Fm1XtUXQwwdqji2AXbT
 RT57p04XXTZLh96+uZxYxVLxsoOzY0VXHPN45mCfmpYPMK5R54TZaaEslIpwafxCwuvyzSdrny
 Ai3PeaE7d0tO7B4lRArTBS0bGVLDLl91/e3/kuoQPjPMd/WkU/Fzo8PyosQAVeRyHIc+HRkQVo
 kPnOg+GFrTJJtAOhPGUOnQpmYDKsLt+zHUey3X/zCp37I+7V8kFty+awGhN6/VrP0A+PdOMXV7
 VvzRFWvIGUHthI6Tf2rZt3wF9MTh2AQAA
X-Change-ID: 20261220-power-supply-max77843-charger-8a1ec1aa5b81
To: cw00.choi@samsung.com, krzk@kernel.org, lee@kernel.org, sre@kernel.org
Cc: mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859656; l=1633;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=zxXSgeF+N/FcFYUiwwpxTIFfRl33eZxABGQPvjTMx+A=;
 b=n/FAaAS9JGn2WCqp/ARjEXYUuUTFNiznInAb0WMMT8a/hOp5oOSA09rVE8FGXkFk3YzZqDktG
 9E6PBDLhn2FAX4TZO53QX0TSqXwrztEvjbg4fET+WTUx3y06+mVanj5
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com

Report wired input and battery state using the PMIC charger regmap.
No DT changes are needed. On existing boards, loading the new driver
also enables status polling every five seconds while awake. It never
writes the shared registers or acknowledges interrupts.

Changes in v3
- Drop the proposed DT child. Match the charger by platform name,
  use the parent firmware node and provide a platform module alias.
- Remove the redundant OF and device table includes.
- Link to v2: https://lore.kernel.org/r/20261220-power-supply-max77843-charger-v2-0-d84ae3806cad@gmail.com

Changes in v2
- Ignore self-supplied VBUS in OTG mode.
- Poll the OTG state as well as the input and battery status registers
  and discard incomplete samples on read failure.
- Link to v1: https://lore.kernel.org/r/20261220-power-supply-max77843-charger-v1-0-693fe7c64583@gmail.com

OpenAI Codex (GPT-6) assisted with review, code, commit messages and
local validation. These revisions have not been tested on hardware.

---
Jiang Tianyou (2):
      mfd: max77843: Register the charger by platform name
      power: supply: max77843: Report wired charger state

 drivers/mfd/max77843.c                  |   1 -
 drivers/power/supply/Kconfig            |  11 +
 drivers/power/supply/Makefile           |   1 +
 drivers/power/supply/max77843-charger.c | 418 ++++++++++++++++++++++++++++++++
 4 files changed, 430 insertions(+), 1 deletion(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261220-power-supply-max77843-charger-8a1ec1aa5b81

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


