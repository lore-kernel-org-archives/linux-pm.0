Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150880;
	b=yO7CKYUXd6Bfd0VjzumA1LmgYDLC33LAUtp9S+bOTj58dGzSdgZx01EDF8svTAYKEunp
	 ai0JPXGbmHMm+hJnE+mWmro/r2F+vkt2GQEomHPiXtXpQ9N6+85HmhJkH8uRFm5osuIYj
	 gv8nAW6mIQxcOT6plmMmorX70sBjwZdViMPpBBlTdeimAMc3HM4rJ8w16WQ2nNlemQojt
	 D7FFIfqKBoJ2VqcNkxz06yV+RnNqHr+8Vg+jJJcza9eqHRFm9+BVaHIcOCx5BYFTrDpZ5
	 jvwb92iJU51ZQ2F2TNLI55IKT2huuIxSKpjcxQ4cCi+i8mb52pmKaWBWXpSu63X+ipg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150880;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2upssKPXQqguBHPXCchALA7sYIiLmVUX/7TbUI7GAF8=;
	b=R6lIVxAo0lDB7hNghsa23yD3SP//VyNhSJGoJMn913aCHfPRAQjN+ogFy2G/VmIj9K4n
	 179gSzcizsgy8WRlZ7/nNY33jfp+VXDIg33wh2ikHxUkngPIJheiynYKNE5ow//6xgREq
	 crhP+LGFhnncjDOgCNXjRmDv84CKv4b0JqbVIDWlX5gu4QzHElJC4BVqTK2rejSQ/XCbu
	 3QjztVd89yIhr+ymxG7JQEFUXi7OyUlNtvS1ySywPX9iw5wtuO4ho/3eSUdGQ3GHtqjBR
	 9yv7MyepdeFhlNmNL/7Ijn3D/LbKWgRJ3CpWHMN2lJbkEwwTBkqW9Bjo9RlIeOqwqcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+e0gDGP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE07A606B561;
	Sun, 13 Dec 2026 08:34:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+e0gDGP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150880;
	b=2EB9kCDpbT9OrI7BuOQOuf/hZJvBMDzFyYWPf2meIUK2khhYbhVG/PDOQ5cvnIxOHxe8
	 fswbHW6miV/7NEciiIxWlbccpl3JR8DEaR1RlGK7E68vB9jCd+VHbxY+wPnJKguCmP2ex
	 67A824Vb4SF8QKPFzR98y42iCGVb5Ikd8oqUl8Nyj40clYzpOn0aOLimhNzZVIOmd6NMR
	 uRzuo/qg8y7qlzTLlaloFzZtcWHd2qpv6MSegHy50TQ6rnu+abFejVzGqmG9HLSRoJMcg
	 g5EH9K68RP8WmOgMVTgG3uKdt/tPnPXw7nVpip/x/tj90EOiCtp8lA2GiXIjnyQJHew==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150880;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2upssKPXQqguBHPXCchALA7sYIiLmVUX/7TbUI7GAF8=;
	b=NSFSQl7ZEhizTFNgMUeB+e50moVqjLJbWq5BCJehnCCE6/DOmt5BwiOkRIoyZBhCwRBE
	 PuRYQnCpn9z2gARGVDSjixuO7b0G6gvBtRuhqP18bs5dPNScwf4TekIQXExWQw99YYCRj
	 aRQxavQkTyLlwN6ivai2LkusGBrphrdrAeA7BYhw3VAC0zXdvOJycYqCbCH7jT9JdI/X5
	 IUtYGYBgszd5m2Eud7tiyGM+Tw5fQd7unqqUMvlOlIOq6/MIxLxzXe/yehOjuW1LY3PAd
	 CptS1Qlp5eT8lfVTpH3J7UYDome+Kw4uxzViHb+iI6uiRm72izjmV2OZx60S6ro1vWA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D21851F0156D;
	Sun, 13 Dec 2026 08:34:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150880;
	bh=2upssKPXQqguBHPXCchALA7sYIiLmVUX/7TbUI7GAF8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=M+e0gDGPxH0GeEKT2MKD4xeCxGU+utrLAnLOcRmBqQBk4ebOsAbB6KEJZfUi7OL2C
	 rgEa0/oMpOF+XqqLw1L1eMowv5yszivEoM2DmTWjL2UESWgYPcBnISBq3wN1H4bY/E
	 gWLFTf/zO+bz6+l58s2XyIqqUxrO855i6bdGn3jFT7BbzYUlpQn+9KCvJ8rdxKIsNu
	 aTJ8CfhJyOmOsQlJjo47bI3ZW0HJSyAXtfb0beMBnfDw+V9jBehZlz029P8bRqaSiV
	 cRSJW23fmNx8MmdWVJaQEMfNK6m0qtmMJn8/PlY5bHUvfadMy4qZczKo1eZw3MmUb3
	 u0q5AUuDk432g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 045015337F;
	Sun, 13 Dec 2026 08:34:34 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:33 +0530
Subject: [PATCH 10/11] usb: typec: tcpci: Pass the BC1.2 operations through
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
Message-Id: <20261213-aries-mt6375-v1-10-ec9d2d66f980@yahoo.com>
References: <20261213-aries-mt6375-v1-0-ec9d2d66f980@yahoo.com>
In-Reply-To: <20261213-aries-mt6375-v1-0-ec9d2d66f980@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150863; l=2644;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=QEQq1l/Fkl2Dhg80UcwWNG+Wf13CVn9hdigPoxEMJSg=;
 b=JNEJPbiaX0B4jk82gmnQ5Cbq6uxyVoQwnLeLeaeeBSJUXz5Gac+72+jjKnERja//DSUSbAr21
 27WXTvq9c2bBdWv2levPHTnItPjio6m9XsbFw7jbZSyzGVB+yzkAc7+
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


