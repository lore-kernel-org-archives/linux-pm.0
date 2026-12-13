Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797180664;
	b=SC7mcf6FGsn4/oNJM+j4LI7beJCBAeNuWXHrdeHO+GA2Xqi+tye5jQzuVL2l6490vXIa
	 NvbpjSCsf0eHUI8M9VR+GyVyvG/BRk6V1iSbOIobpBTowtfd+oiCktpY1twH5QVptxvtb
	 Mvj9aodgzGfOq0x200GCIMltzY5S+wAJtYFkifPWwv+TrldKyhmxYFCJI/7d16sy3/9N/
	 vWS4ROhZNdD1jBEACHLc4dN0xQYld0504tH5N+Aks4cNCrH9ib16Vt8FSL21rqodBHPLj
	 SprMmyglmKRBzLY+JW4Op9s3iG2hVteTcA6ErU9HLoBEQ42BPqnoEZojAsoN5ZiMJ+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180664;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2upssKPXQqguBHPXCchALA7sYIiLmVUX/7TbUI7GAF8=;
	b=TKM5HP0uw07cKGgVPQ4uBH+BG2m76NGulXvSSZ8K01OIkj4yX8yoyvC2x0cTH9dizEnt
	 jvIgZDUxa9Rr8URs0cAqrMJBzvCuHh/bOKCbc2pSEi9Vz5vldPZ4SQ/KljB+jpLPaOnMM
	 pSULNdkw63Fzp/xapYvzsFDs8MZHAWzUZdwIB5k+v42WEBPU9DgtE4QLy9H9uOmJLyVQL
	 49P70qYG46w3QfJR7Pt+HRN8Gf04f+cdQeBTkMZcClHf1D8Ad7ksZdpFvIMqRhJiPB7v9
	 Z4mwp83KWs9GIwuXOvMiivERwuIfn5K4fnGWgL7cpPMpetxyHMoMjCsQaNw3TXfyUYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UfnGn7uP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8330060A2623;
	Sun, 13 Dec 2026 16:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UfnGn7uP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180664;
	b=ilAwEMO1jguWGPw0iwf1dh1mgpFUmzgut9Ir46cY0atrTEDYjrXssux6W3A6xvDSdccY
	 XVKlHC7xwsy2Wm0y+IK1CTHSdRblflfm0f7qFpn6GK5yqfddMWlVeZE/Razf1Dpn64Juz
	 0h+kZCd98AY7xqGfAUeMsSSY5VoEGxRkErmKze6FhmFynoN683fHtzQAC0XHTRmBaq0mA
	 H5ZRg9xsNqJwNXNSdJon6u68BDi9/9YmmIT2bNK4+roGbBTwcwOqn/MaiZx/XfF+HPJGE
	 3KLfGBgYpsU2jgpB3LucjpLrn2XIZlKNIBXfK5FMdcVIPuiO1cxufsI2wpPFNMSo0cA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180664;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2upssKPXQqguBHPXCchALA7sYIiLmVUX/7TbUI7GAF8=;
	b=zAvjHVLuoTOqIZo1aIBH/lwrHJliAZc2DLO6vzNh7WZRhOjjYhzUwwessSv23nHLGJ8y
	 TOljbWKwBKt9vTCIHUsDdSH8MCS/U8q1RASzdeYDkefCjKK4EnlkJV5v/IXoOWDVAoSqQ
	 5eOK6HmOt1pn640bnRtbgRlPJFV5LnT4+mcxUcBttCAroZ1IK3t1G8iT+dOKndJ1eN98C
	 MEtLRaDDVHlqoVjT0UlczFX2LFgjf254L6ISxSxsiV9bE/DA7R0d+ZuP1sxCOAWvdqhRN
	 jNH0Z3TK1pZcewI3jpfXmhmWifs5M9JCtNVtQBkTnxo2WY5CM5Ay9iGvJHX4XVdxMLQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5AACA1F01567;
	Sun, 13 Dec 2026 16:51:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180664;
	bh=2upssKPXQqguBHPXCchALA7sYIiLmVUX/7TbUI7GAF8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UfnGn7uPC8RcrcYmvLN83ykQKyQa68QLSv3Kszb+MTFkhOQ6lrAjyJZ4wUBa5M9/g
	 tY2u4zDNURFPJ89mOY+gACJ0OI4f1ofCXsoUzqPXZVv0QaQyAtYIfrtNMQcOpRylUM
	 30AtkV04eM61CK4q6gFmg9Es3loEpfbdi8/oDj+BWUo50rXblNPqkLoLeGur3IkEct
	 Qb+uov5nmkdHAdNu6JmR1VWdv3C46YjMk9c1ZsxmXIzEDXqq5l1v8SAgplBB3sGo1w
	 +kstwBl6Yr9OshKpuG6HNeVZIq9WgVYgHkOiNbu2awbgPfRjDh8qLYcON27fRSAeIR
	 hgSzgglcoppzw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 312D1535EF;
	Sun, 13 Dec 2026 16:50:57 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:21:02 +0530
Subject: [PATCH v2 11/12] usb: typec: tcpci: Pass the BC1.2 operations
 through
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
Message-Id: <20261213-aries-mt6375-v2-11-622da5156ad6@yahoo.com>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
In-Reply-To: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Lee Jones <lee@kernel.org>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Badhri Jagan Sridharan <badhri@google.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org, 
 mfd@lists.linux.dev, linux-iio@vger.kernel.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180652; l=2644;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=QEQq1l/Fkl2Dhg80UcwWNG+Wf13CVn9hdigPoxEMJSg=;
 b=W4n99CEWXCBzCaggk8D/qynh2hS5hUgg5mhbaYL1+OU0ONJAkizGma5VUSz8J4Y070gcsXQEI
 JWEZYWwBdZ0CQKPCzlOwPTAQ1ynnDkUs0y8XVOMVF7fLJZg0K3XDqLC
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Let TCPCI drivers provide the BC1.2 detection operations of TCPM.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/usb/typec/tcpm/tcpci.c | 19 +++++++++++++++++++
 include/linux/usb/tcpci.h      |  6 ++++++
 2 files changed, 25 insertions(+)

diff --git a/drivers/usb/typec/tcpm/tcpci.c b/drivers/usb/typec/tcpm/tcpci.c
index 94277de40843..1c2238fbadde 100644
--- a/drivers/usb/typec/tcpm/tcpci.c
+++ b/drivers/usb/typec/tcpm/tcpci.c
@@ -379,6 +379,20 @@ static int tcpci_set_pd_rx(struct tcpc_dev *tcpc, bool enable)
 	return 0;
 }
 
+static int tcpci_start_bc12(struct tcpc_dev *tcpc)
+{
+	struct tcpci *tcpci = tcpc_to_tcpci(tcpc);
+
+	return tcpci->data->start_bc12(tcpci, tcpci->data);
+}
+
+static int tcpci_stop_bc12(struct tcpc_dev *tcpc)
+{
+	struct tcpci *tcpci = tcpc_to_tcpci(tcpc);
+
+	return tcpci->data->stop_bc12(tcpci, tcpci->data);
+}
+
 static int tcpci_set_vconn(struct tcpc_dev *tcpc, bool enable)
 {
 	struct tcpci *tcpci = tcpc_to_tcpci(tcpc);
@@ -929,6 +943,11 @@ struct tcpci *tcpci_register_port(struct device *dev, struct tcpci_data *data)
 	tcpci->tcpc.cable_comm_capable = tcpci_cable_comm_capable;
 	tcpci->tcpc.attempt_vconn_swap_discovery = tcpci_attempt_vconn_swap_discovery;
 
+	if (data->start_bc12 && data->stop_bc12) {
+		tcpci->tcpc.start_bc12 = tcpci_start_bc12;
+		tcpci->tcpc.stop_bc12 = tcpci_stop_bc12;
+	}
+
 	if (tcpci->data->check_contaminant)
 		tcpci->tcpc.check_contaminant = tcpci_check_contaminant;
 
diff --git a/include/linux/usb/tcpci.h b/include/linux/usb/tcpci.h
index 580fbdac7ede..6f273966e557 100644
--- a/include/linux/usb/tcpci.h
+++ b/include/linux/usb/tcpci.h
@@ -213,6 +213,10 @@ struct tcpci;
  * @set_orientation:
  *		Optional; Enable setting the connector orientation
  *		CONFIG_STANDARD_OUTPUT (0x18) bit0.
+ * @start_bc12:
+ *		Optional; TCPC-specific BC1.2 start callback.
+ * @stop_bc12:
+ *		Required with start_bc12; stops BC1.2 and returns the result.
  */
 struct tcpci_data {
 	struct regmap *regmap;
@@ -228,6 +232,8 @@ struct tcpci_data {
 	int (*start_drp_toggling)(struct tcpci *tcpci, struct tcpci_data *data,
 				  enum typec_cc_status cc);
 	int (*set_vbus)(struct tcpci *tcpci, struct tcpci_data *data, bool source, bool sink);
+	int (*start_bc12)(struct tcpci *tcpci, struct tcpci_data *data);
+	int (*stop_bc12)(struct tcpci *tcpci, struct tcpci_data *data);
 	void (*frs_sourcing_vbus)(struct tcpci *tcpci, struct tcpci_data *data);
 	void (*set_partner_usb_comm_capable)(struct tcpci *tcpci, struct tcpci_data *data,
 					     bool capable);

-- 
2.56.1


