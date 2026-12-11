Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796953881;
	b=txqmxIABTemQ8I9rT9rvPSm966o2yPkabWkkZWi17eyOQbiw+bnGh2FWfkYVffDS5aaa
	 1EEpaT1Too08Co4SonZ4S7p2bBKTOcgVaD9w7ujDMQ57xNb08Fpj6io/dF9UCTHT2ua8u
	 UgV31g9sR5X4sruAHwSiuEyY/vRqqIEwyXDP7Sv4Lx0rgjJgjXMP4cYLRTYeeh8s9JlFg
	 fcDUOgGDcM3/KUbJ4NycFNaC88liX8BGbRjfZ2MTkJdESL9XiQweu7BxKXjBf316cId6g
	 cvI0etwi44JjIXL6j1i5I/2Rcsrqz4HfqQv7WXNF3U8/JfwfqPtx6FourKG28B2Itew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953881;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AoSvaf3yA+X+lrxvstf6gPdpvMULiz8HW0SFNWuT1q8=;
	b=PJM35Fkymp5Mz2RN5KVPYeoQbpk7b87afukGZ7O4NhaMUmWdwN+FWw8iSSopP6uGtAfK
	 652bm2u0wkwc/lbgXkpBDygtMdTyOYovo28sw5xu9z58mXh8IBwmV+5FGr15Pdt4ZZ0X4
	 tvM357vfQ1/o2tPVUIghEReMmPMunM4oaXBKpZD8g90ELg27V7Q7EQKHwNPsBCqHGhGgW
	 jXuxzjUnb5tMBtbZpIemA95koN1wkFgPbOLAnIUWygBTsKCl62G1dVidQpgdmbQgqwY9h
	 joQdMjKjpXswGz8u1CSKQiL47WYH9wsaJS0gr5EdguWmhI2UtyPG/tORh8oEe10g5HA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Jt/9LWrs";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78057606A325;
	Fri, 11 Dec 2026 01:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jt/9LWrs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796953881;
	b=IQAUODNBOImpSSZhMHIWFYWhABhoAffeX0CvAjWro+YJTCoNVRAe6kO1jxV39PwuIzWZ
	 zKEkSNiAhmCtFFTXaIM8L3BQw5Z6Yq99fdVoPgCe9t+1LLXVJwQPLIuFsSl4aFlLhaiml
	 GWwffTedHjnXHHOCoLF55sa6Ky6yxt1VKAZeuc5V64B7O0NVHGS353xZxqT19CUjHrEOc
	 QYqnAJQlbZzgdiL1DsHnOomN4RyxTHCbDWPp/wUi0PrpjcWjYHxLiV/NNK45Fon0ikj5s
	 FxWmfwIUQkoFnkghkJCT7B0QMce07QQSz/2pzdOt3luQFC9nAj4U9FbxwrZJkWPp88Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796953881;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AoSvaf3yA+X+lrxvstf6gPdpvMULiz8HW0SFNWuT1q8=;
	b=nXcKh9hNVM6Rp1fF6stXyiXwR7sno2eEop8amc5CuEeZ3QyFldECS/fWsBTT4Jm+6roc
	 TPooz1IrMh/JXYK7mEkay5+ntY7dpEvDtE+/gBfN1JczelVBXcn3AvKevtCealqHldoYd
	 ldwdaK+Mu270lVDttuZlpjPeW3qsH6Vi1BDAhnEcX8fkuXddxvTEZ1cmhikoh1qqppFvj
	 CFoJCim/zyZ2W8yyNnajXms/8zgB1MMV5Lxl8SY48+BqTbx3yB7REYR6fw8bZLVHadGik
	 nDYSeTBpCJmDFeCMZwhiwLXrba77+tl6MTkj3RMYrvcPGJZZOxlSzW0CJVV3NoOAzbA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7D3E71F00A06;
	Fri, 11 Dec 2026 01:51:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796953881;
	bh=AoSvaf3yA+X+lrxvstf6gPdpvMULiz8HW0SFNWuT1q8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Jt/9LWrsROsAxN4pX0JV7rdLgbM6iUl64O77KxknndY4hsE7P3N/esWcAxjGNohuH
	 QyawD+dfS0IYgrxMgJgjl+sXnTIAF5zEYk2kS2rn9JSGZH0FMZeZPHQWlGnNgR2lMt
	 GGd2NeyhBSJOGzqaG1sJUhut4dDYhTs7qWrXq40qiKhth0NI9U1sdam3T2oQ02abdz
	 Pw4txZFDzNwPhCyazjydtlPwQUQ4Bsgls+joRMl4woQNUqWOTlnlbjVo+vtI9kHsgR
	 tkYClznNvCjrBs3YaUHkY+fP0gzJccivoVSVUGNrglAZjMoGa0gjujC9PPCtljLiL6
	 +x8/38tMDJ//w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 03EF75240A;
	Fri, 11 Dec 2026 01:51:20 +0000 (UTC)
From: =?utf-8?q?Dawid_Wr=C3=B3bel_via_B4_Relay?= <devnull+me.dawidwrobel.com@kernel.org>
Date: Fri, 11 Dec 2026 02:51:12 +0100
Subject: [PATCH RFC 1/7] dt-bindings: net: wwan: add Qualcomm SDX55M
 flashless modem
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
Message-Id: <20261211-work-sdx55m-rfc-b4-v1-1-760486466777@dawidwrobel.com>
References: <20261211-work-sdx55m-rfc-b4-v1-0-760486466777@dawidwrobel.com>
In-Reply-To: <20261211-work-sdx55m-rfc-b4-v1-0-760486466777@dawidwrobel.com>
To: Manivannan Sadhasivam <mani@kernel.org>, 
 Jeff Hugo <jeff.hugo@oss.qualcomm.com>, Bjorn Helgaas <bhelgaas@google.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Abel Vesa <abelvesa@kernel.org>, 
 =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, 
 Kishore Batta <kishore.batta@oss.qualcomm.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Chris Lew <christopher.lew@oss.qualcomm.com>, 
 Daniel J Blueman <daniel@quora.org>, 
 Sergey Ryazanov <ryazanov.s.a@gmail.com>, 
 Johannes Berg <johannes@sipsolutions.net>, mhi@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2065; i=me@dawidwrobel.com;
 h=from:subject:message-id;
 bh=kIJCkODyQJ/Xqp22G1Bn0a4xijj1OPYXhoq0+l+J81k=;
 b=owGbwMvMwCV2qrTGfeXVd28ZT6slMWRLh4veK04yOmLdtnDlWraDm13mxcv+0u8qv7dm96rTc
 U9zjWP3dZSyMIhxMciKKbLopQXtsQp++f3di9/hMHNYmUCGMHBxCsBEpgUz/C/dbbq1yejmgsdX
 fafKsc/V1uK94Tu5n/3upd6u15Yv7A8xMvx0lylgFnJdts3O/uf6uwf0MzOehFY23Vy0ZeqiU7O
 qLrEBAA==
X-Developer-Key: i=me@dawidwrobel.com; a=openpgp;
 fpr=B64A778E0E64049A70C831C8B7B81FA12B282A92
X-Endpoint-Received: by B4 Relay for me@dawidwrobel.com/default with
 auth_id=901
X-Original-From: =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>
Reply-To: me@dawidwrobel.com
Content-Transfer-Encoding: 8bit

From: Dawid Wróbel <me@dawidwrobel.com>

The PCI IDs of an SDX55M modem do not tell whether it has flash of its
own, so they cannot select how the host must drive it.

Document the PCIe endpoint node, with a "qcom,flashless" property for a
modem without flash.

Signed-off-by: Dawid Wróbel <me@dawidwrobel.com>
---
 .../devicetree/bindings/net/wwan/qcom,sdx55m.yaml  | 56 ++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/wwan/qcom,sdx55m.yaml b/Documentation/devicetree/bindings/net/wwan/qcom,sdx55m.yaml
new file mode 100644
index 000000000000..baf0b7342260
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/wwan/qcom,sdx55m.yaml
@@ -0,0 +1,56 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/wwan/qcom,sdx55m.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm SDX55M modem (PCIe)
+
+maintainers:
+  - Dawid Wróbel <me@dawidwrobel.com>
+
+description:
+  SDX55M modem attached over PCIe. Its PCI IDs do not tell whether it has
+  flash of its own, so the qcom,flashless property marks a modem without
+  flash.
+
+properties:
+  compatible:
+    const: pci17cb,0306
+
+  reg:
+    maxItems: 1
+
+  qcom,flashless:
+    type: boolean
+    description:
+      The modem has no flash attached. The host loads its images over MHI
+      and the Sahara protocol and serves its EFS.
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    pcie {
+        #address-cells = <3>;
+        #size-cells = <2>;
+
+        pcie@0 {
+            device_type = "pci";
+            reg = <0x0 0x0 0x0 0x0 0x0>;
+            #address-cells = <3>;
+            #size-cells = <2>;
+            ranges;
+            bus-range = <0x01 0xff>;
+
+            wwan@0 {
+                compatible = "pci17cb,0306";
+                reg = <0x10000 0x0 0x0 0x0 0x0>;
+                qcom,flashless;
+            };
+        };
+    };

-- 
2.56.1


