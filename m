Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798082933;
	b=sGKE+MPNTeEFCDVl9niWngRLtAjcrRGYXX6BhH8JYVAYL2gtKdZk18xSNbObLXeBYFh8
	 +cY2YDJlycDMiCxxxyCP7xy67nU1Y0iVW0asGIwt+kRi/8CsPGwiihoCP2oXyOE807wRo
	 9EhkUV/ax4i2m6iVP9brukf/Ok2yYMmAywKPYRfXWS8CvGbxtbEww9nzPrILTA95srD0D
	 LbFRf5ucLmtZYkD4m3a3YaNOQbVMWYE+IOhsY9+dxDh9mp1CeRwjhJaF6cLYvJgv6xGLw
	 rovWsyBNbEBZGKZWf3lPGRCCqYCH45sJFJZ4fD0XGFKTcjUtZUyBRSrrt+tyj5LbobA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082933;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gTrEuNpFE+ys8b80iFbtK/Ed5hpWBrGqUT53lDuPwMc=;
	b=v2cgisJVljdpuShBDQTYQnphqmz2ZmS/nvcIB0J6YzCyjy6sF48jqI3QzzOsCnBtfLQ7
	 hOmqm0yCKmuR6Q2nct7Ace6WfQsrt1UNhRqvsda/hJT5sEUjEmpl9RXMwR4FTVYDJD+/Y
	 f8Te1Jg7l+JR8Eq+mnf5oys+RTJfKnOt2fVnLsbQxAC4BZb1Epy2NoeamFmq+zB5Uq4XQ
	 9WRdhA6A1P8DhSp48g2jg/ZsmxFJVyySaUvubII+fB63hMj/XW9j6PcbZ3hPnzIDW16Lz
	 Vt9U+ZwZnMhAmJPGuoEJmZOmxafv1C7evnORelm2WwIDI7Hv5IvDXdzOn90Xbih0tMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QEyRzzej;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46A73606A336;
	Thu, 24 Dec 2026 03:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QEyRzzej
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798082933;
	b=J2GdYqeARvqSBZAW5veyfR0xsq+DXI0HHHoqoFmdTuYcV18iyZ1oJfN0BkFInnNTJgvu
	 cSld/vm1ab/qmP0c5IO5DDuUkjS4PdEgAjTH74NVJJY4uJzRXhudSWMGdr5BGaKblDuLf
	 QwUwl8qbGhfnvYU242TEuhp0/UmnREcp9Kwj3+TQpECeMJ11ycwxu3903xg7IOWbwDx+6
	 AGXO15pCpjhFDskem/jqD9435xiafdAeh1vPsmFOfBOmIpS7v0cNPtNHxMX9CDTU7TgPT
	 tCwsP+8wxeGkPVHHH5196Qnz70BQOxpHUUqDmQHueuqO2RkdFQlNKDDKf4ZHMQdLQOA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798082933;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gTrEuNpFE+ys8b80iFbtK/Ed5hpWBrGqUT53lDuPwMc=;
	b=CZ6dAE3XHZPdbpNZxZwR/Fbj1f+OUS1zaaCvsul9I8SZpgwF6dJ6CeetmT65Zi7/vi2a
	 R502M8TQPxcJk+MnIoc0d7rXAnRlHcyk/qGQ2Yy4f1T+gU/8l4a8ExMBJvhx61FGKXT2K
	 rB3DKXI5ZjqOy0vgihMSLLi5b3aO9/RDtIBrtniBIM5hrEatvKRRntcH5xbsP//Lnevk+
	 dx4VknqVbwWIxrXtjzzYz6P2mNd02f8ia9KKXkw6W6C8z9c9bJGiHNURpadtTJ4GPpIjV
	 PB3CgNE7AvI54qez0ebN2XqrtUMNN0Vwh4tz38DEAzxQbgtZe+IkFOoCZK+9O11Takg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 455C11F000DB;
	Thu, 24 Dec 2026 03:28:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082933;
	bh=gTrEuNpFE+ys8b80iFbtK/Ed5hpWBrGqUT53lDuPwMc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QEyRzzejoMdtk9IagQvGyFwKL7EGU+jGVcxOolWztFsbCWbJH2YTLRpI8mcd4GiEd
	 GPbHgAupMQ1O3cr74ql+oPVH/cYzNuyVCaAdZoeRsPLw7LTsa9SsdsqzcUoW9i7Z+N
	 fASdV/dtjaWShauP3XAl+NM/nryRmBGS0L3T0IIUnBvKSs/4hc/J4HajGS3vXiEi3I
	 CFWgeM+4PREVIcZyuadPaXXRVH0N4JowNZsbe6W4zJFaLK6AlurQotVn7XKB8KGju7
	 Dv3DPlmoyD4DBIM9q5CTA3Cwlgbx0ta0cMS5yKicwLO6OguKcSUlPBhtLR9/tTOwVy
	 AQijgxAvpuO9A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C7BF757303;
	Thu, 24 Dec 2026 03:28:51 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Thu, 24 Dec 2026 03:28:50 +0000
Subject: [PATCH v2 2/6] power: supply: max17042_battery: Report cycle_count
 in full cycles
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
Message-Id: <20261224-b4-max17042-v2-2-56e1d576995b@enser.io>
References: <20261224-b4-max17042-v2-0-56e1d576995b@enser.io>
In-Reply-To: <20261224-b4-max17042-v2-0-56e1d576995b@enser.io>
To: Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>, 
 Purism Kernel Team <kernel@puri.sm>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798082930; l=1564;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=ZwSztnUY0ShSPoQy6vPjw0acp5hWMjPMUkZLAWLxx+c=;
 b=bnpsFWRo2c307fIkm7cXCoyTJb3olKhcVV3ND5MhzzOCjGnvjEGJvXaKivwyMqVuukH/iNkGo
 LLVYSOVsDcVBlsqikgG8i6zaI+L29DTg4iCiaOT27DtOoCKU8/dCZf0
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

The Cycles register (0x17) counts in percent of a full cycle: one full
charge plus one full discharge adds 100 (1 % per LSB in the MAX17042
and MAX17047 datasheets). The driver reports the raw register, but the
cycle_count ABI is in whole cycles, so userspace reads a count 100
times too high.

On a Samsung Galaxy Tab S7+ (MAX77705 gauge, handled as a MAX17047),
the register rose from 30 to 89 between 2026-11-02 and 2026-11-05, one
LSB for every 2 % the state of charge moved. Over the same time, the
gauge's own current, integrated, came to about 0.65 cycles of the
9385 mAh design capacity.

Report the register divided by 100. A pack with less than one full
cycle reads 0. The MAX77759's gauge counts its Cycles register the
same way.

Fixes: 086ef502c202 ("power_supply: MAX17042: Support additional properties")
Signed-off-by: Erik Peterson <emcp@enser.io>
---
 drivers/power/supply/max17042_battery.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/power/supply/max17042_battery.c b/drivers/power/supply/max17042_battery.c
index 7104b61a53aa..9217942eb59d 100644
--- a/drivers/power/supply/max17042_battery.c
+++ b/drivers/power/supply/max17042_battery.c
@@ -310,7 +310,8 @@ static int max17042_get_property(struct power_supply *psy,
 		if (ret < 0)
 			return ret;
 
-		val->intval = data;
+		/* Cycles counts in percent of a full cycle. */
+		val->intval = data / 100;
 		break;
 	case POWER_SUPPLY_PROP_VOLTAGE_MAX:
 		ret = regmap_read(map, MAX17042_MinMaxVolt, &data);

-- 
2.56.1


