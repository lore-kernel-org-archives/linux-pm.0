Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798095211;
	b=wM7HSowRdlZL36YjfXQ6nQy7q+NFN91U+WfcjIJpn/AwYSky1f2A3Wmbl+fKVB+vFQ61
	 5ZReuvT0rlZU2MQzIlFxWDmv7dDiRtLk0svDGdrZyo5oPabHbPIYw+6GyiRCTVz7oo75e
	 FPAOsnBoqIFz9AvhXL/8J4bZWeSp3ahRQNrkQGetBnVzvut78pztzc6h+4iDat67STfdO
	 3CVoOqj5NCCWpuRZaGg03Zf6ZUR4nO/Br3pJHy+/DXCnEn/U70rrESmhpEb+zZ6HQTRRU
	 hoPIaAnvSwwTC+98x734GpijX6nk2M13EoxAnrXR5uL/ozChmaZNfrj/B9k/x/9zFCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095211;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UYZ7DWG22uSvUZD4soQau+tkHy5WI2TDITSnCiI+jCo=;
	b=uFmAzH9pKibRX5rZIpv6rXKrkJx8V19i+PkA25Iv9i3Swpc24dOXuNGHbxRKiu9lB6VA
	 wfjCFJ/tDEnhVogq8KafIqsJMxffGM3N4Iw74I7Yt/r16v4xUDDYnjkdLMEZLrRtFsJyR
	 q5v10zKT+511xYwK7BlGiikX/7e45EAzqrEBOjz/LQkmFeSwFyGazMsX8yGKxJJDcbA71
	 uXiMpE9NKUruD2FXqIHLcs7F6axTu5+PRRUw0rqBKzNtcb+MCyHryP/imOAs366xjBde+
	 8dwwgXoMEAMZW3vt5+nTMVlVXlqh3uxpS3MAVdvxDYxImLZjLQIOyjW0sWDbqw8fsyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JsbstH8e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A36F606A339;
	Thu, 24 Dec 2026 06:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JsbstH8e
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798095210;
	b=kLeTvI6CTK7Jq6ANJ2zyro0hj12yzPQLqW/pF5RpbjB5gAN0Ks9QH/W3tOpMVtdv7n1f
	 ZzpNNsoQEpxrgqXf+rJynNfJ+gxEzxKKEO6dxthFmBqn5qiRsOiWUZW+d62Nh9HO+oP87
	 oieV1UF0ByaI64sSsIk7Hv/RY4MfZ6qBYsd8UAcaXOW2tCGmCESUuUrrgQhtk6jsDvOz9
	 NjsIpgdeFOTBs3H3VgICp4Xd0R5S/lB48oGDXpQH0RK4GlHcpyvmL6R2Nple/x0Ak7cti
	 1MJupOsI60CCHtZHpEgJ5f87loNFYjkc/Gjcq/awrQT1rQ6P9SrXZz8UJXvk3d5w7dA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798095210;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UYZ7DWG22uSvUZD4soQau+tkHy5WI2TDITSnCiI+jCo=;
	b=bX5tqZGF8SwqnJWapol+CGLjY8rfc7GUd1BQp7qg8U+2VetCOSK6Q+oTx7Jz+3Gxly+K
	 VrJzlQWfupiNutRVXJUcnDa7wKnOfqaCz1yquPra/wzZZ2FS11uGBQCfnMk4Gm8b5KAOZ
	 Zo74mV0iQaXHxqL2p56v7VufcZSo4/DGaJ8Pc2lF1IIIzvZirJuVRxgVt1JltLCCGYkUG
	 E7wlrnyr02Ta4ERUZyZUnzNoM69G2DZLL+Wn/qRqmdeJ0q6effieHSPiWf4mC4cfS+2h1
	 hrTC1BE79rnbFrQdkVi7WmUC5hMh7SHvMYCBVDVkyUyIdG/QBA4zXaImqtVvH1F4O3w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 44D5B1F000DC;
	Thu, 24 Dec 2026 06:53:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798095210;
	bh=UYZ7DWG22uSvUZD4soQau+tkHy5WI2TDITSnCiI+jCo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JsbstH8enyD/gTJztw4+7Hdn1V6m7sHZQIv6Qz96klJdwiSCfoYaDfyrD/a6FQxot
	 jVrvh4jzHDMa763xIVhVFj6kFnEf/R+j6CnLfgxjCfhk6/X8XuKpUY9sTgabdqa2zn
	 45XxXd/SHtVnjOYN9pV+reyviD9ln3KuR8nLV+857JQhJxKhNS3wIoIq9QPhqIz/58
	 UvTlPsa6auO32ouRkehODQuuViVV3IS9B1qnjJQLgeVszzS2GAcdZ12GRcTmKntVxh
	 VTHbxF8vHZfiSGgcXV0Wiz21wkMMBhJNZJqp2WWOlpUUVXeki1oaegF9bZpR2koeiH
	 gRrjO+CK1aKJg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C6F2C573C8;
	Thu, 24 Dec 2026 06:53:29 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Thu, 24 Dec 2026 06:53:26 +0000
Subject: [PATCH v9 1/2] dt-bindings: thermal: amlogic: Add A9 thermal
 controller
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
Message-Id: <20261224-a9-thermal-v9-1-6b13e99ebd10@amlogic.com>
References: <20261224-a9-thermal-v9-0-6b13e99ebd10@amlogic.com>
In-Reply-To: <20261224-a9-thermal-v9-0-6b13e99ebd10@amlogic.com>
To: Guillaume La Roque <glaroque@baylibre.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798095208; l=1125;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=GjrKob31FA8QVoReKyvXs6DrTJSlzRoquIYpPrA3DFs=;
 b=Mv8rPTRBqvHN4fQjmfPBlGZsQ873il5fFrQKK4hsFUEqIlSUovQ6vk2DrA0sZth5nGZ6l4WRo
 zfM3534LtX8Ae6nR8gTIaalzfbkLE4I3O3XG6/TGGXBaSpQw9xOxuaK
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
Reply-To: xianwei.zhao@amlogic.com
Content-Transfer-Encoding: 7bit

From: Xianwei Zhao <xianwei.zhao@amlogic.com>

Document the thermal controller compatibles for the Amlogic A9 SoC.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
 Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml b/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
index d125e92742a0..5d443e5ce6dd 100644
--- a/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
+++ b/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
@@ -27,6 +27,7 @@ properties:
           - const: amlogic,t7-thermal
       - enum:
           - amlogic,a1-cpu-thermal
+          - amlogic,a9-thermal
           - amlogic,t7-thermal
 
   reg:
@@ -88,7 +89,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: amlogic,t7-thermal
+            enum:
+              - amlogic,a9-thermal
+              - amlogic,t7-thermal
     then:
       properties:
         clocks:

-- 
2.52.0


