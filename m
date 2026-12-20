Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797757857;
	b=vPlTzD/PNso7tji9XZ4j9M30rXW0GDW56tUzLEu+WIYrUOSb3JxDQ8HJNnKvGGxqwLeU
	 U6JlCXphmQpki6YlVVfVKsZqOvUPV1oFruNcZu6yrr+luF7yv9jjs2fGhDydfNz4FYxtj
	 g8XyYdHWZpzt3XZjTcwF1VAHY988sYGZCmwxYRHVe99lLMkvzF/pTzESmE7GnPK+PzlRq
	 23SGmgAgPPCquxm95lndRRE7eXcIzdJEBJ7SW9fkwI3BDUUl9PpFTRrdZtNUvxU7lbZj0
	 K4je/kDt5KfKYB+Tn4a/yKDrKMgdnI7MT9kagowpcUrtZlWLENn6JFX1GU8ctK4ycgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757857;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=S4i+nJVkhwn8avzbyvDR6Qkl0Aitt5Jpu3U7gFBZD/g=;
	b=jRXgt1sAVHRIFLg+Tc2c5mGQ6YHkgELR9OSO6sJy7E98dzX3caHR2/IZE7zGjvmkPpYi
	 l31ZLGimRNIs/1gSjOEOvw7UPNyaIK7TptlGr3Q5Q9RZJzJH7YOzyozsw2+Dsr66vkYWV
	 IyfLguOwrr7vPhHhBm80PsP+tKaXsAKJOretlnxgjLbHQS6gs7ZBtSKpydFE+N3xCAYmf
	 QEY2rB/Q4osxa+rLgnzxOU5G1zH2FZ64EpXyQBL6TTlq+2O8htiqzePw5+4VXMnsDy6Kc
	 hg/YcKgDIeJ4j3CUoWkKM1Z3Z3IyaV2LTRdId0Akl012ibF1x/7g0qqejUiZyrgqdHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f7XE0Pj1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B134D606A33C;
	Sun, 20 Dec 2026 09:10:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f7XE0Pj1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797757857;
	b=OeIrjx8KDmeTIJjsgDBXTit1uprQ2jSJVkVh6WCWxD6TwEXpvsuGZ36u2//8fuD7U+it
	 PVlmBDmqZZ9gYKhHWf+g4T4oYYLlMqRSBS854TxzQmUqUU1VjoReR4XJ9KT4EHxVVYier
	 1CqUPzRR5cjVcJQix2F2Sep6UPTA6sXCRwxTqoM9kUzutorn7B5Tk+gCTOVHe59Wr0w9/
	 rsLM1Hwj7Kr7Ma71Q9QqvMcYoISEm59q7/E2jM4A0wG6gUVMjQiJgBmpld9c4AUj7gAeC
	 X++U+scFBPy0O/D/8+LVv9tgeVO2h5KDsawURI8zXOU4+GPCN0fVQcDmrgpXxLBTJtg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797757857;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=S4i+nJVkhwn8avzbyvDR6Qkl0Aitt5Jpu3U7gFBZD/g=;
	b=Q9uZJcbdtTwo8wINdMJiIdQi31vXYHGF1rWKv3s2tqoI/M+I7YnZN1CizuyYWy3y6Tye
	 gDyh8ZRIV8IsaGU3JF7g1vRvNR5QFOsy/WILPsW4qbucb3Ji/mJ/HT9UKjaeTWIwckWyt
	 Z3Y0rxsa3FZRPfWKHLcMEVSFnLANMYqonbZ0wWQhON0t8TV9v1TgmB3ppuLfg4tYuyvXZ
	 bDH5jFOrB+L/lnmV/2/m+XwgIzcOUq6tgO6vvpX05WN/uOxsHiGlENj32F7fSih6FzEFn
	 5I2Kawn44NJ/2dWfhyVq9BIePve/ukeQAZviIDQcLryPuMrd4pVlVobJAl8GQG19TOQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0D4BB1F000E7;
	Sun, 20 Dec 2026 09:10:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757857;
	bh=S4i+nJVkhwn8avzbyvDR6Qkl0Aitt5Jpu3U7gFBZD/g=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=f7XE0Pj1N2PQ9XViQ7cH3v5qdQmvgeqQ9uww84IfLM1dg/k6jypUa1f0y99tsSITX
	 eBf+XIZ78QiCj7PYXvDSsC+Qffx9byb1SE3HDV/d7SyPIeaYV3CJTcj85lhPkE5FeE
	 9zGVdWQYsGaAbq3kUXxMQfdPsSn38gQ+1NCEgwjzfK6xpBqXRcLGw5QVrQTtKbzpzF
	 ZTf1HSXPCW2/WE9YBqc7BcOhkyZH+seetq6Xd+G+aIHieJnzLdXQ03EI0JtfLhLw5b
	 GcynNGNaNlQ+XiUJJhCV6tgEH2aL3NPSrGNEV3BzPvfWccEoP/3yRsCiWccGrl18cL
	 cA3jsmt5vRrog==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8CA3755C14;
	Sun, 20 Dec 2026 09:10:56 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH 0/2] power: supply: Add Maxim MAX77843 battery charger
 support
Date: Sun, 20 Dec 2026 09:10:55 +0000
Message-Id: <20261220-power-supply-max77843-charger-v1-0-693fe7c64583@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2OXQ7CIBAGr9LssyRAaSG9iunDAlvF2B+h1Zqmd
 xetj7OZzLcbJIqBEjTFBpGeIYVxyCBOBbgrDhdiwWcGyWUtpORsGl8UWVqm6f5mPa5aG1Wy7MZ
 LvhsU5ARiZY2A3JgidWH99c/twWmxN3LzN/o3Ij2WPDwfGlhMxNzY92FuCu6kdZq07gyq/EHla
 4+lRq5Mpo6098qSVNDu+wd8dgTpzQAAAA==
X-Change-ID: 20261220-power-supply-max77843-charger-8a1ec1aa5b81
To: lee@kernel.org, sre@kernel.org, conor+dt@kernel.org, 
 cw00.choi@samsung.com, robh@kernel.org, krzk@kernel.org
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 mfd@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797757855; l=1300;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=xWYtt1JTwkFf02FaPcykL1wmBuoTGPdr9MhvkfMDbkM=;
 b=2A/SW9xskBWwCmdCNHttHyT0+lUNTVHcjMGM2/S1giDqx9hhXnPUPu1atTUCQBOWNMpEy3Dwc
 FO02La93gP1DIv+dm6Vc9wy7HiIeQGs398YogR2g/IknONA0UWVHxWJ
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com

The MAX77843 MFD already provides the charger regmap. These changes
add an optional charger child and a read-only wired power supply.
Boards without the child keep their existing behavior. Polling reports
status changes without modifying charger configuration or IRQ state.

OpenAI Codex (GPT-6) assisted with a review of kernel conflicts,
matching, error paths and submission rules, then revised the code,
bindings and commit messages. Checks included git apply, checkpatch,
arm64 W=1 object builds and targeted DT schema validation. These
revisions have not been tested on hardware.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
Jiang Tianyou (2):
      dt-bindings: mfd: maxim,max77843: Describe the charger child
      power: supply: max77843: Report wired charger state

 .../devicetree/bindings/mfd/maxim,max77843.yaml    |  18 +
 drivers/power/supply/Kconfig                       |  11 +
 drivers/power/supply/Makefile                      |   1 +
 drivers/power/supply/max77843-charger.c            | 390 +++++++++++++++++++++
 4 files changed, 420 insertions(+)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261220-power-supply-max77843-charger-8a1ec1aa5b81

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


