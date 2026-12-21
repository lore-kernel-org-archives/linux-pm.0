Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797839317;
	b=S7eQ84fTM+Jd8lbXBIfyiUBAwT8Jedms0YiS07zkd3J+9N+d6g4mLVTjkijesft8n/G/
	 hFe42jQv5Pb7G0eGqikv7SYnp4FCTZ3+zAwQH4JnA+FZnLVnAYhh1/ciEVSMXVb2IPctY
	 az57NmfZ0UiMz3afX43eKznRnTsheuNskJGYkLy73s92+qlilpWfd+T8xTEIYZ7WYRJ66
	 f/tOSzutzNG8ScbyBTVNxXdbycI/lsSiYEm4jY53mj5k287QwsN6sW5eIyG7uPf44vo/j
	 1FPCaEPd/oQv26kaGtHK1u/yN08+M9TBg7Pibyek/NXsqXkXvMUf7SxQi7Y9CyU1/7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839317;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GBar9g9JdFzsgkQZjsyVLcCao07JR0H6pKeQMjsghV4=;
	b=a8HJkDLZkRnu4g2YAnv72DpBS3ui8p2lw5L/xXSA2Tpj6W6eXFwhX+AbMmwZGZkUbrQz
	 +3+yhV238KFx3Ipl9a8/ECOXAgPLIurWS+OLgomg/K2F5+uLrvIdrOGspidQX2r/FT6J5
	 oCOLpbtAHBL0ejvYMaJTG3/qnpqYTb5jmmH5jYoFRIVMARVvxzAHTmkl/7su4tIbAAl73
	 X4CXLi1/LXBXKjxT0u1B/Ga6KDRABp4+j/6bZxMSV0gsmf3Qs9eJtom4WB4wm/Qb41xLQ
	 QfBe9yeToxsr7xjB3o4tIN4c0HLd+m5s+sErrCYNb+FCXRof+2rkbs+AyEE3RgKBtVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JvUGRyMG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C315606A68F;
	Mon, 21 Dec 2026 07:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JvUGRyMG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797839317;
	b=aakozfpSCWcGMiBPKddDIGm3IFofY6NHKsPFSX0H97JJeaG9ZmU/hOb2GHtqAAzSX8dL
	 lv6Jdi4JID+q6PWVfMaNQJ8+foU3Q3E8VKwid2LXDCzbFzH0Ci+xEGUkE6exucu3UiIHb
	 PHelH+4Dl82V7QF8kYv9rjcd0tVxy4ZKDPJCHY8ha3xBxIGk3RcyvSz+6SKKwoLi27/Rb
	 eYVbgTbYZwb5sA4nkhm+igbM/vPzKW1XUMltJEve08GOpBl4q0E9B6e+ABF/+//DCDxmk
	 ye7d38LXfkbvqkdVakUSEa/ovjf7c5Myo2pG9HSR2y5uOpTu25tNEFj+w4CfJGDxiZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797839317;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GBar9g9JdFzsgkQZjsyVLcCao07JR0H6pKeQMjsghV4=;
	b=t+wzRPF+1+djR7TmqyV9Ve+GVAiXXG143vHNQnj3PoKorDBUcVhAiZqb+ov9gE3rIQbN
	 QsHuc3e2z4gyh2gWQc/C8Ac+8CpQnO1g5WmnNxaJ/LjZL2w5+oTsVHFAePuVl5KEucIxU
	 tJKiRgV0bEUw1S+uXigvNTwVC3oFIJpv2kjK7TJh8bOf7r58gtPIt/ipRYNRptjSyOB1D
	 i8CIsRyl6CovxB5PfBNNBZwwvTYH5uUr+6O3baa7kl2eFnhG5sf2m/09H79/c2mtRmUaQ
	 2jNk9BDyYsuqOHL6VEr9qotOuvpot232ktt5oNZpNs6Ahd8+U5rkqoROEYp46V6m2Hg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 915F61F000E8;
	Mon, 21 Dec 2026 07:48:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839317;
	bh=GBar9g9JdFzsgkQZjsyVLcCao07JR0H6pKeQMjsghV4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JvUGRyMG7/68YlwauSHIkDvuGDztTQpVtRUJGDw0ltaMhrE4yHsPMU5WYZfDq8KBb
	 xDCG6mb4KaZe8j9lo6YEHMV2khF3uAJnydMJF3CbtIYJB5X9tPw7FTDCTI6shl5EUE
	 lRtrYfbZs5MVNPANxyrcLtDeUD9mgITWNScCXV5ZgdZJ6/EoUtQW2NmTmSRXfUz8zX
	 RINxUz0+5fS6eG9uoAPQ2oVNcLac4X37VFF0p5kR9Ny6W1NgNhiYjDbAX0/wbaS4go
	 x0t1u5Ef6NhmkNiaHQX/W+b884Mbhu+2I5ifMxlyojRRvUO2QiXAT4DAte2zQ3ha+3
	 WhFUB6u0tuv+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 208E656042;
	Mon, 21 Dec 2026 07:48:36 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Mon, 21 Dec 2026 07:48:28 +0000
Subject: [PATCH 4/5] dt-bindings: power: supply: max17042: Add a
 temperature io-channel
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
Message-Id: <20261221-b4-max17042-v1-4-90ae61a26cc5@enser.io>
References: <20261221-b4-max17042-v1-0-90ae61a26cc5@enser.io>
In-Reply-To: <20261221-b4-max17042-v1-0-90ae61a26cc5@enser.io>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839314; l=1646;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=CUQTEq3jEqbOe6EH4dUVIkn3FPyE3UYzpht0FjUb3qY=;
 b=Lv1PwQvnRgsUxuZ1PBdy37yPMKs3dttG85AC94Bz0rBooXq7McFFzAGjsBhRHLviSaHVTDMj6
 ZS+UXFks1SKAvElQjPYFfAogyQJgKxQXNCG/OeE06QvSdEwQ4Y6CeBV
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

Some boards wire the battery thermistor to an ADC elsewhere, not to the
gauge, and set the gauge's CONFIG.TEX bit so that it does not measure
temperature itself. The Samsung Galaxy Tab S7+ is one: the thermistor is
on AMUX_THM1 of the PM8150L PMIC, and the MAX77705 gauge's Temp register
holds only what the vendor firmware wrote to it.

Allow such a board to name the ADC channel, so the driver can report the
battery temperature from it.

The code and this changelog were prepared with the help of an AI coding
assistant. The submitter has reviewed both and takes responsibility for
them.

Signed-off-by: Erik Peterson <emcp@enser.io>
---
 .../devicetree/bindings/power/supply/maxim,max17042.yaml         | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/supply/maxim,max17042.yaml b/Documentation/devicetree/bindings/power/supply/maxim,max17042.yaml
index 2d9bad1c658c..19e509f52bc9 100644
--- a/Documentation/devicetree/bindings/power/supply/maxim,max17042.yaml
+++ b/Documentation/devicetree/bindings/power/supply/maxim,max17042.yaml
@@ -43,6 +43,15 @@ properties:
       Resistance of rsns resistor in micro Ohms (datasheet-recommended value is 10000).
       Defining this property enables current-sense functionality.
 
+  io-channels:
+    maxItems: 1
+    description:
+      ADC channel that measures the battery's thermistor, on boards that
+      wire the thermistor to an ADC instead of the gauge.
+
+  io-channel-names:
+    const: temp
+
   maxim,cold-temp:
     $ref: /schemas/types.yaml#/definitions/int32
     description:

-- 
2.56.1


