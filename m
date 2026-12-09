Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796778966;
	b=HdLVRRnIFFsFg+N8GXZHzMPl9usbHykodxAKpa9ea98ZdMlXlXGkCPqhdN1yflf0yycA
	 lPS6yQCWVRgm3cw7rvf1jhlqWDhKmS6SjqemPpgDyzpVtkQmnXyRXrZx58VRXgGxbVcVx
	 kRQdNPQFO5SZH7dvkZEH9FOF1q41kN3JWNGGIGrSkMTsTEKwtpZJB88VvXWCMrC3A5DMn
	 NoKRetCa/mhlq9/BEs8quJa5RBY9OCuE274o+z5GxutVoTGUYHyIXTvmuU5SDIs50arvB
	 vvO4GJLnskzUjzfmzKmvHZZTm8FGglC+FGQz0LIvmn75+M0ZWr7V0bpD6vtLpze5mxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778966;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wfZYm3W0CZW2oMfNWiRXPLSQvB2kF3VRv+eWxlfwrSg=;
	b=V56iZtpWz6q3LLULell3IBoPrKT0YUWeO+EsEOd7LLqUguYJ5qaowhv2Tz4tKn+wtjwg
	 DywBQJjW+ItCsc3i1dhEcSSPIBQBS/7GTIPYLUIQtB+tBqozsQEYI+WjH1+QGb4khsSzD
	 VMxzJZTmgaeb9dfcQUsLbRhDmz+OQPwBSQIyItSETZSX+3pRZbghb3gAnRNGsFUaWhjdI
	 6OCF9BBUONluVrtiA3cCueQyA9SedzmlCwNzMP3kskoYOMJyet92EU7k7xcgRE1tDAPqw
	 wCyjMSHNrS2c5DHY7Gdan5W7zZokXR04eZBtV6ZDyBiRjBzu6msUkr9eojCSgfk0XMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDiE83CR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A03606A688;
	Wed,  9 Dec 2026 01:16:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDiE83CR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796778966;
	b=aYQZtMJqQxIl14UxUaHfNJqIzP7UNDNLvLAETjRudLI+64Qsc32LWgF5pkCYSxt61/Nj
	 +fn3xY6Og9YQgUYsiZETpnjekLGpTSyYgr9BuI9CRGW5kJo+K2Tggv04d51ji4ZIS8s8Z
	 qMob5Yq9Xp/HS++J2R6bmD1bDsL1u90AnfhMrjZAY7OgZZG/rFrxb8mQ7p74mA5eJ79lP
	 FU5iK/PD9wAwZj0LLzilsIR375sMyBRxADgw9iL9OO/GsyTHWgTHbcmBZqTtefSw7I0Nr
	 WtumeztekXXKfK+p4qj9dq1/cqn+fa/3h1IuVxIja0llyOMP5ms67xirRTJ2W+esAOA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796778966;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wfZYm3W0CZW2oMfNWiRXPLSQvB2kF3VRv+eWxlfwrSg=;
	b=gJv3pAefyS+IwDEx4wl+MHZ0473ao9CqBCCf5Iuv21bl1xjbc7wCbW6OKAnSF1HtSnT4
	 /86WeCLuIDRsR+4qgVJEAHjOihZ/emo3Xiq9rey0NXKnkFp6X6v8TVRPKAjxSqz6kgTfB
	 e8Eybz3mR8oviL0+QsxehG8UkdkEUhf6gFDnK4BPZCI8nTDEcBml0Ujlenzw7bK0FC6Aq
	 /k8mwHEpvVZR+oa/VrxssHlBXJKnLlNzUgq26irNfcm7YVJLsfO3vXy9dbHJrn0Si3fCU
	 eJwfuq5xy4OfFJ0kKmcdFCgLJhssQIAN/LBq/+fH/W8avvVNU3mJ/1Q77Scz2WD/cqA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 807911F00A07;
	Wed,  9 Dec 2026 01:16:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778966;
	bh=wfZYm3W0CZW2oMfNWiRXPLSQvB2kF3VRv+eWxlfwrSg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fDiE83CReeNyednzib321qGCDkdAua3fq7Nwex012d+7EpHxIQUeXwfP4KC/7xQGv
	 qbR9z9zIb0JgklsFTW7Uo0LGYhEbcEJklREAgchAO9lfQve1VrJlZw8Of3M/bGF3nb
	 JWVbD36P7xskoa0Eaff7ou3mQdwcVqXeQ3soAgFct43ieUi/eeVeA07f7369a/k2sr
	 j2FsOO1pbo9QBLvXhWkoBU6PK2uprU0j3a17SSJJNcY3jl4sf+wwGtVsd/+1/Eqdd4
	 m115JUqw1Tbwujdm4iQdl+DafnziV+WFwgOSqVw3iTZkn+2mLzL+Z9nmOBYsL+3cEf
	 c5kp957qEBozg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0ECC55167C;
	Wed,  9 Dec 2026 01:16:04 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Wed, 09 Dec 2026 02:15:51 +0100
Subject: [PATCH 02/10] dt-bindings: mfd: qcom,spmi-pmic: Add fuel-gauge
 child node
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
Message-Id: <20261209-qcom-ported-fuel-gauge-v1-2-44e9c345ec53@ixit.cz>
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, linux-arm-msm@vger.kernel.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
 phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1273; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=INVJZ9DUlFiRndW6opRRTiAWvKth9AtsjNGH8YxRiSg=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrGKvRhzxuu6AQquwYmIL8tDWJQqEg3P4h+AP1E
 TfFt1BCvD6JAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxir0QAKCRBgAj/E00kg
 ciqzEADAf0QLDXJiz8HytJIdYw5FKcGF/L77q7Z2QIjxuptoyG3YYoUIxVY1L3lL0sYHeIbZntU
 oAASNO2QkFDhU/BjH+XvY3+/kr4fNrlsrp5E7g2hNkQnO7mUIfff7FdpL6e6g3UqYxp3lZcwjDD
 5iR05JoUjiGY/0tDVc73VhZRRbr59meyk4Zoh6ZCibI/Q1viD01+7LzDNfSChMP+i63b3u4BcI6
 m+TLpfYSeToJ2ok4vZ6jHxv7iEpG1MJUPEMRxzXj5ZeoGlOuqQx1fVZGTG+Ye2inxqRU2N78ik9
 ZEZTVg0Wb+dN1C025vNQU0uGmvu0rQ31FX31Y7fuk+RmzYboNZFzR6eCfnz82h1goT91hIZeeYm
 JdQg1AswTvVro1Dee/bWT3PXOV+Wf0wqBjg5+r75a0yqYtDOFT1hN+9tJElwgOooUKIWtjuCzme
 YD7DJvL+H0erv//DNJk5G1TZmjPs1tqV6hVv7mlYvCMLflV36l1ZlYio54rLpsg2hekTrq3TaFw
 Gp+G5eco4Sr2rcfFmRY8d+hF6BJiGpSUbFBqY06iqaJmKrSinbvW79zaD5dEsyrWJkJMoMwASiS
 Kj0F4umEwAxghBRJ3v6m32yJnJveFJ2nFQDA4ZtOOzf0r+LNpO/ckKZTErPzE0k8tCzMFKMLKAJ
 C+mQi59e4ClugUQ==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

Allow fuel-gauge@<addr> child nodes under Qualcomm SPMI PMICs referencing
the Qualcomm Gen3 fuel gauge schema.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
 Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
index 7a889d8883835..0b0f19efbedae 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
@@ -160,16 +160,21 @@ patternProperties:
   "^charger@[0-9a-f]+$":
     type: object
     oneOf:
       - $ref: /schemas/power/supply/qcom,pm8916-lbc.yaml#
       - $ref: /schemas/power/supply/qcom,pm8941-charger.yaml#
       - $ref: /schemas/power/supply/qcom,pm8941-coincell.yaml#
       - $ref: /schemas/power/supply/qcom,pmi8998-charger.yaml#
 
+  "^fuel-gauge@[0-9a-f]+$":
+    type: object
+    oneOf:
+      - $ref: /schemas/power/supply/qcom,pmi8998-fg.yaml#
+
   "gpio@[0-9a-f]+$":
     type: object
     $ref: /schemas/pinctrl/qcom,pmic-gpio.yaml#
 
   "^haptics@[0-9a-f]+$":
     type: object
     $ref: /schemas/input/qcom,spmi-haptics.yaml#
 

-- 
2.55.0


