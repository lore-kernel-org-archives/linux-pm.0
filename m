Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797778464;
	b=wmCNX8gv9Ep1V2nj315tvrYx7NTR/rxP6wpIgqcMbwopW4SUwLTtL6v9+YH47wsJZgBc
	 K9s/v96CBWBXN1CzKHx7VLUmtfqT0bYcY9aaIMdOSHqsPeywnfatZ3eVaBJhp27bxGrfh
	 jC3QJJuoVb98ORS2+k0d/lMRldDIqoDKuJpOxLsM+W35UKwSqQCWEuy70eui70oql1Jho
	 sk+D8r8Znaj7NN9n1mIyQ2Ad2MGNercilOXJVZxQMdj3agtG2Q6znjZ+I1VD/DuRrdLge
	 zR3ws5ep4ok8nZ6qtmmqR/gmd4SEvaeswDmWyy95xRVQ0C7bvMu4YC0sekdwsx6kSsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778464;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ywU73vGaPixITHBvrZoFKuLe8x++PFmgYKBFT8VmM8I=;
	b=cE/jHcxrLFVJTiEafbdYKRl7gw8fFvWN5rNWhpT5mftj6bCydqpc9eRoMYi+Xrcf1BUh
	 6UXho8YtyLS5TCyU3Ty2vWIfjjQZ0OlC1tNZe6EhqXOtH7eoZai+/xZ5W6fJr3stxiKRG
	 llxW4QQNxZDAnZoKAQDR69jq16QFREwgmL6t6LEE1nP4Hdm/dK/4j6/1q2MW0B5m9nxLe
	 yXpD7Zvc7R77qxRZ+McUfO6WdH3JP+09V+2Yq2wE7B6RQBWpRkI4/YOJglwFShZi5H5bY
	 1ttFzadoRWxKHEjPjIhXao0geAF5BxtzmxevcKI7h21Ry+/bC/PpkmkjeTyDL35L1kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LvCWlAsC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E749606A681;
	Sun, 20 Dec 2026 14:54:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LvCWlAsC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797778464;
	b=nIBEjrzk0zPG+A1hQEnu00Dqcx/AYPZA5PBepq3cJzeTP7uNGAAvYrQ1lvv8mqg27C9c
	 nGis5pJ9KHA7UtpgznzvQ36k1CTdR/9juH3JbgdqlUCk3Xq7n2wtvadXzc3ZgKgXdF5wl
	 +sDL5ht8gVDCtHin7u4SF6fCB768nv2D7gYX7Nv59FQ6o4R2w/mxlMJCHXsr0MievugxG
	 65tXMR1a7pelNlEGCg4+XCqSXY3ojhNZFsPFDMOla/mujHSmrjOww1iGIL7aK3KhYFJWm
	 Bd8KcpE1UvU56k6be/lBHA13mgMlgcz/GmNmlo/wJzy/iIHBNrxsRb4hJK9MliOxanQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797778464;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ywU73vGaPixITHBvrZoFKuLe8x++PFmgYKBFT8VmM8I=;
	b=UrT2QdZ2klJcj5EzVZTMlECyLo+LJM5Sr4rbpZ02GKD2xP5n2Ji6WiXGt95T9vXLlEy6
	 l8WJWtxLdkw0+Vn5h4AKC+Ozy7ylMwAQqTqeiWSW/JyihJaJYG3D9EqhZGCCsw8cLI7nd
	 fwwOT3+F3UfdnPjtdXeEPmIe2GQDtc2cCyK2UvXVkNEt9aDwr8+JJfmncLX8Qq79nKgYX
	 uWmrYMD255QbMJX7LLresn6eymh9eraYH7JF9LDkGlA+ghFI8aDuKV8tXmaT9NBEcvpKe
	 2M1Gqdhb9WkwxvXuAFhjJb0aHgOXRQIOBz0JdtoViFF7A4A2qnJycnOdUVP7d5/v3yQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9BE7D1F000D9;
	Sun, 20 Dec 2026 14:54:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778464;
	bh=ywU73vGaPixITHBvrZoFKuLe8x++PFmgYKBFT8VmM8I=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=LvCWlAsCE90X4CD59a7FIRmeVKWvNecFjvn2NNjaRhr27qBKq0qFe+k80vRugXMP9
	 uYGXBZrWlENVXz+2YTICENOve7gopOYIydpOFrJ6+ITTvlfDF1CHiAB3CiFW4dn7PM
	 jtE6NQ+IEz4RK8QIiFi0XivumfkLPdxMYJ25iWIyo6kNNbLKdWnhVNmIC1VvXEwoU8
	 5cQpz8JUNYln00L5pTmOk8A/lfd/ru7v15jKrekQo4yvkKaU4Fh8CJbxr4SvnRygSs
	 6ffsAlZrdINKsW0l5UYkfsFS5wy9RuywQkCNdJyIf9+dM4Pqt3WcdpRzzV9gYLS/NZ
	 ThvnmYcArNvbA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2CD1255CF3;
	Sun, 20 Dec 2026 14:54:23 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] power: supply: Add Maxim MAX77843 wired charger
 support
Date: Sun, 20 Dec 2026 14:54:21 +0000
Message-Id: <20261220-power-supply-max77843-charger-v2-0-d84ae3806cad@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42PQW6DMBBFr4JmXVe2MdjNqveoshjbA3EVArGBJ
 oq4eyekB+jyjb7e//OAQjlRgUP1gExrKmm8MOi3CsIJLz2JFJlBS90qraWYxh/KoizTdL6LAW/
 WOlMLzuae7w4VBYXYeKeAHVOmLt12/9fxxWXx3xTmp/Qvkem6cPH8ioHHQiKMw5DmQyWD9sGSt
 Z1Dwwua2EasLUrjmDqyMRpP2sDTfkplHvN9f2ZVu+yfu1clpGg/ahaG1jSu/uwHTOd3ngHHbdt
 +AWPHsxgoAQAA
X-Change-ID: 20261220-power-supply-max77843-charger-8a1ec1aa5b81
To: cw00.choi@samsung.com, sre@kernel.org, krzk@kernel.org, lee@kernel.org, 
 robh@kernel.org, conor+dt@kernel.org
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, mfd@lists.linux.dev, 
 linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797778461; l=1346;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=xOLKRxYfes0ickYCB/N5lWmYWYG1tam94V+STFpSjH4=;
 b=q3oBGXvBuhLX3c19UuIhBH15raG8cjLAePJjF6vJCEjxsIVAVUiHNXmjBY8Jxz6N4rG1P7UrW
 KrZ7OxVKRQRC7fjW9uUX7ehmrCZgUSxlVpl2mQGIe7jIBwwSPA0CxFB
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com

Use the existing MFD charger regmap to report wired input and battery
state. The optional charger node keeps existing regulator-only board
descriptions working. The driver never writes the shared registers.

Changes in v2
- Ignore self-supplied VBUS in OTG mode.
- Poll the OTG state as well as the input and battery status registers
  and discard incomplete samples on read failure.
- Link to v1: https://lore.kernel.org/r/20261220-power-supply-max77843-charger-v1-0-693fe7c64583@gmail.com

OpenAI Codex (GPT-6) assisted with review, code, commit messages and
local validation. These revisions have not been tested on hardware.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
Jiang Tianyou (2):
      dt-bindings: mfd: maxim,max77843: Describe the charger child
      power: supply: max77843: Report wired charger state

 .../devicetree/bindings/mfd/maxim,max77843.yaml    |  18 +
 drivers/power/supply/Kconfig                       |  11 +
 drivers/power/supply/Makefile                      |   1 +
 drivers/power/supply/max77843-charger.c            | 430 +++++++++++++++++++++
 4 files changed, 460 insertions(+)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261220-power-supply-max77843-charger-8a1ec1aa5b81

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


