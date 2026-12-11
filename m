Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005908;
	b=dzw6tDyH1NykKiOLaiDQ6biVNZET4GtI2LH3OQiUhfumBoGibQlSgBviwlHOeK3Gcrw1
	 bRhZtQs1rIlBo17rinEr/oZYlyxVqN4Xh+mkRTCwdSRANlypjAw1YsupC3pGfHNz+DZKO
	 cvIm0GA57bU/8b1AwuBmkzKgUUDdaitwv9YkOhMvTGlD41mThiwYYAiYZ/RGGchC1YAGi
	 H8XjOgY/+nHCrwHRSldYEuX12KC2CIjp9MzENwH13r1UGPBtfrIwwy4tBc3Iy7wCBfBfa
	 KoBq9c1GYqlMIgWDplvETZJKI2aN1VP782mBCVhLzjs12ck1KclG9ZXBKvfVLpDQLOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a0FeZ/iOJ5I2U/xS01TgfqlWYD2KkNOS3nQPWJpFVRk=;
	b=4AUyTrVZ1+ung72ao1JorQwaQXts7cblwxxFgCFT1kzIrE7Lz+Z/brhIoX8hCddKYIrV
	 QFCSG+IJNd5cHhmEFLuylGU/7HNT1KD1qy6MN4/Gyd07gfr3cYnbBSOKD2YFdeMlzIxU7
	 Khrh+AB92hzGC7Z1B9N5TrOGq2j1QOiL5gCclMQ34FudHjx46r6VlrfoDTH8CJ4cMb5y2
	 dps5mbEpw0InfyY1abD2FSjJ6hhQqtTT6jX4jenQGK7RxCzMZsqR1KR/mwjYDDF0sW3rN
	 Fm+7AFkYkL8+m0kPtUrmFJhLeJsbgHTBSghjA4oa7x405T5XVJ21yq1SFQx3zz+VR2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="V/PZXdAe";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C70606A330
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 16:18:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87C70606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V/PZXdAe
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso7675945e9.2
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 08:18:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005907; x=1797610707; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a0FeZ/iOJ5I2U/xS01TgfqlWYD2KkNOS3nQPWJpFVRk=;
        b=V/PZXdAe5eCM8cilu1kiEI1hTrw3O6h3Q9yY5xo/r8ONdg6q8MNw6CnHigxipYUomI
         +LCud9gWYzVt4lSRNq3LhpU3SNf7DBmz4W1t3VJ4iqSPx6UtfBPMOGGgdaGwpULOs69Y
         oxkhdQaCZi0ia4o20LZxg59yqrQYEdvPAgF4CbDXRN2MJRXrDwJyMy78H9Fc8BxjzW41
         EI4wEnjyZoY+wuznvuoIZbcL/Q2CEfPz6fZavd4CviQhlly5ws2N7Ye05q+KeUZEizbV
         CQF8KtstXDjwORoRXSyanrmp99jzW5WBqLRd3ZcN6iKEU6bv4wbsffBOGPItJjbfqbEZ
         qsLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005907; x=1797610707;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a0FeZ/iOJ5I2U/xS01TgfqlWYD2KkNOS3nQPWJpFVRk=;
        b=st7b/fndvglFS3M1S6cjt67T/JD4FM507Vw2vIcHP7hGkCbIL+LYXHZ5KYTeXNgVaG
         CAHGyFPZtjrVUbFPHA3M2pE0yGoXrG7NBS65vaIIB346gwoKgUdq2JWgqR8mJLCEYkS4
         XwQ2rg2X+WyL7PnwgOkCqwwJ0zCGPg0WgjN6BXcf/ve3lEDz+S0C7AA90fhJ4Ysawe56
         Eczdjhu2hH+C/hOuQcV2yL7lDGw5YSv1k3tU4iKOcTQfbmHD0KXUeyj33lwKMcvZ/o1N
         LrCIsumnTo1N/JBNJL6USaSRLsEVrgQXj3GDBUjZXA+c/tgzVRECeE+o4pMFbnjRpR1g
         xjXQ==
X-Forwarded-Encrypted: i=1; AL+hErEwWroaZeVN01QI/nT0qRQp6ln0+JF25usjSBI2OI7Vd1q+V11kaF/IJe78yArheY/8fLoJtf6Uag==@vger.kernel.org
X-Gm-Message-State: APuU4Z9Kuu4ob+3ljkOMxuyYtMNiLdxqUlGp8cGqsw6jAMK2zuwQSL+t
	MPfwCwWAmBhKOLpmQuflxXnv7GqWaulIuSfBTgTWtbUb2rNxipSlmZ4E
X-Gm-Gg: AZFdTZcOalXSY6ErTsMdjV3RNR3knRa+h3j2fUkQe9rNvnFVSiY9McREguIHyeeZStq
	dqKHBICaZDbwJBMFEn1IqU393s4KCU6ZH2k6LORtmg6hU06Xq3S0l38zcAkHEuWvp+VKz+Jwldt
	5H+AYlbwpCSbB4Ois6VO9gZXob3q1CP7RiZ7z5lKgaKWlkrEUG8c2fRpNHAwfGp1/BOZE95TGPM
	Rl8Z7AER8ypuD6NAGVdSS3E2hmwlGDSKDjFMTjrze4dvublZPU1O5f1W7WdBcrxQ26IoE+Xt2Rz
	sIs+5NYv+kbcQh9k8sdnvWrD3e5A14+G9igMI13hlYMwBmryif2g1sZtrRN8/kWEvgo6EQlSdxF
	SbzVqhFBfL4x4bBE9zCL6tIEma/yCfQQWMoEqNMXdkvEK/VWXGuidMR/0TNyeTpH0SY44xclZMS
	2muNxX9z+SqKk6lwEIFVBkWTr+8/WmP9RZDDTGdOM3YaKcH7jPMtSH4lyuyMv/tmSOI+TeG1Mgd
	UMpxqHFiRC8ik9jele1CVXeJ01st1kbwgSfnMrKDuFitIfhQbJrpZeek3y8P+FL/hGN9hcS/GzT
	nAn1+lJ7Guxrey702sfN1P3Lp0GPp4IsR4eYD6bcDh28jn4smxLHuRjc3K3NRGSRxW1v1MQakmc
	yGoy20OIKTCopeVNc+64=
X-Received: by 2002:a05:600c:c104:b0:4a1:e672:5721 with SMTP id 5b1f17b1804b1-4bc27a583f6mr59584785e9.13.1797005906895;
        Fri, 11 Dec 2026 08:18:26 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a469adasm63162355e9.4.2026.12.11.08.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:26 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 4/7] soc: qcom: pmic_glink: Deliver notifications from a freezable workqueue
Date: Fri, 11 Dec 2026 18:16:05 +0200
Message-ID: <20261211161608.1773-5-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261211161608.1773-1-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The GLINK interrupt is not suspended, so notifications reach the clients
during system suspend and resume. The clients handle them in work on the
system workqueue, which can then use devices that are suspended. On
SM8750, unplugging USB in suspend-to-idle makes dwc3-qcom access its
registers with the clocks off, and the SoC resets.

Queue the notifications, and pass them on from work on
system_freezable_wq, which is frozen before the devices suspend and
thawed after they have resumed. Queue changes of the service state as
well, so that the clients see both in order. Responses are passed on
right away, as the sender of the request is waiting for them.

Clients treat a notification as the latest state or as a hint to read
it, so keep only the latest of identical ones, and at most 64.

Fixes: 58ef4ece1e41 ("soc: qcom: pmic_glink: Introduce base PMIC GLINK driver")
Tested-by: Joonhoe Kim <26rote@gmail.com> # Lenovo Y700 Gen 5 (TB323FU)
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/soc/qcom/pmic_glink.c | 192 ++++++++++++++++++++++++++++++----
 1 file changed, 169 insertions(+), 23 deletions(-)

diff --git a/drivers/soc/qcom/pmic_glink.c b/drivers/soc/qcom/pmic_glink.c
index 0e354fcd87c9..805c4ee85bba 100644
--- a/drivers/soc/qcom/pmic_glink.c
+++ b/drivers/soc/qcom/pmic_glink.c
@@ -14,8 +14,11 @@
 #include <linux/soc/qcom/pdr.h>
 #include <linux/soc/qcom/pmic_glink.h>
 #include <linux/spinlock.h>
+#include <linux/string.h>
+#include <linux/workqueue.h>
 
 #define PMIC_GLINK_SEND_TIMEOUT (5 * HZ)
+#define PMIC_GLINK_MAX_NOTIFICATIONS 64
 
 enum {
 	PMIC_GLINK_CLIENT_BATT = 0,
@@ -41,15 +44,23 @@ struct pmic_glink {
 	struct auxiliary_device ps_aux;
 	struct auxiliary_device ucsi_aux;
 
-	/* serializing client_state and pdr_state updates */
+	/* serializing client_state, service_state and pdr_state updates */
 	struct mutex state_lock;
-	unsigned int client_state;
+	unsigned int client_state;	/* last state passed on to the clients */
+	unsigned int service_state;	/* last state queued for the clients */
 	unsigned int pdr_state;
 	bool pdr_available;
 
 	/* serializing clients list updates */
 	spinlock_t client_lock;
 	struct list_head clients;
+
+	/* serializing the queue of events for the clients */
+	spinlock_t event_lock;
+	struct list_head events;
+	unsigned int num_notifications;
+	unsigned int num_dropped;
+	struct work_struct deliver_work;
 };
 
 static struct pmic_glink *__pmic_glink;
@@ -66,6 +77,14 @@ struct pmic_glink_client {
 	void *priv;
 };
 
+/* A notification, or a change of the service state if @len is 0 */
+struct pmic_glink_event {
+	struct list_head node;
+	unsigned int state;
+	size_t len;
+	u8 data[] __counted_by(len);
+};
+
 static void _devm_pmic_glink_release_client(struct device *dev, void *res)
 {
 	struct pmic_glink_client *client = (struct pmic_glink_client *)res;
@@ -149,13 +168,62 @@ int pmic_glink_send(struct pmic_glink_client *client, void *data, size_t len)
 }
 EXPORT_SYMBOL_GPL(pmic_glink_send);
 
+static void pmic_glink_dispatch(struct pmic_glink *pg, const void *data, size_t len)
+{
+	const struct pmic_glink_hdr *hdr = data;
+	struct pmic_glink_client *client;
+	unsigned long flags;
+
+	spin_lock_irqsave(&pg->client_lock, flags);
+	list_for_each_entry(client, &pg->clients, node) {
+		if (client->id == le32_to_cpu(hdr->owner))
+			client->cb(data, len, client->priv);
+	}
+	spin_unlock_irqrestore(&pg->client_lock, flags);
+}
+
+static void pmic_glink_add_notification(struct pmic_glink *pg, const void *data, size_t len)
+{
+	struct pmic_glink_event *event;
+
+	lockdep_assert_held(&pg->event_lock);
+
+	/* An identical notification brings nothing new, keep the latest one */
+	list_for_each_entry(event, &pg->events, node) {
+		if (event->len == len && !memcmp(event->data, data, len)) {
+			list_move_tail(&event->node, &pg->events);
+			return;
+		}
+	}
+
+	if (pg->num_notifications == PMIC_GLINK_MAX_NOTIFICATIONS) {
+		list_for_each_entry(event, &pg->events, node) {
+			if (event->len)
+				break;
+		}
+		list_del(&event->node);
+		kfree(event);
+		pg->num_notifications--;
+		pg->num_dropped++;
+	}
+
+	event = kmalloc_flex(*event, data, len, GFP_ATOMIC);
+	if (!event) {
+		pg->num_dropped++;
+		return;
+	}
+
+	event->len = len;
+	memcpy(event->data, data, len);
+	list_add_tail(&event->node, &pg->events);
+	pg->num_notifications++;
+}
+
 static int pmic_glink_rpmsg_callback(struct rpmsg_device *rpdev, void *data,
 				     int len, void *priv, u32 addr)
 {
-	struct pmic_glink_client *client;
 	struct pmic_glink_hdr *hdr;
 	struct pmic_glink *pg = dev_get_drvdata(&rpdev->dev);
-	unsigned long flags;
 
 	if (len < sizeof(*hdr)) {
 		dev_warn(pg->dev, "ignoring truncated message\n");
@@ -164,12 +232,16 @@ static int pmic_glink_rpmsg_callback(struct rpmsg_device *rpdev, void *data,
 
 	hdr = data;
 
-	spin_lock_irqsave(&pg->client_lock, flags);
-	list_for_each_entry(client, &pg->clients, node) {
-		if (client->id == le32_to_cpu(hdr->owner))
-			client->cb(data, len, client->priv);
+	/* The sender of a request is waiting for the response */
+	if (le32_to_cpu(hdr->type) == PMIC_GLINK_REQ_RESP) {
+		pmic_glink_dispatch(pg, data, len);
+		return 0;
 	}
-	spin_unlock_irqrestore(&pg->client_lock, flags);
+
+	guard(spinlock_irqsave)(&pg->event_lock);
+
+	pmic_glink_add_notification(pg, data, len);
+	queue_work(system_freezable_wq, &pg->deliver_work);
 
 	return 0;
 }
@@ -210,13 +282,14 @@ static void pmic_glink_del_aux_device(struct pmic_glink *pg,
 	auxiliary_device_uninit(aux);
 }
 
-static void pmic_glink_state_notify_clients(struct pmic_glink *pg)
+static void pmic_glink_update_state(struct pmic_glink *pg)
 {
-	struct pmic_glink_client *client;
-	unsigned int new_state = pg->client_state;
-	unsigned long flags;
+	unsigned int new_state = pg->service_state;
+	struct pmic_glink_event *event;
+
+	lockdep_assert_held(&pg->state_lock);
 
-	if (pg->client_state != SERVREG_SERVICE_STATE_UP) {
+	if (pg->service_state != SERVREG_SERVICE_STATE_UP) {
 		if (pg->pdr_state == SERVREG_SERVICE_STATE_UP && pg->ept)
 			new_state = SERVREG_SERVICE_STATE_UP;
 	} else {
@@ -224,13 +297,78 @@ static void pmic_glink_state_notify_clients(struct pmic_glink *pg)
 			new_state = SERVREG_SERVICE_STATE_DOWN;
 	}
 
-	if (new_state != pg->client_state) {
-		spin_lock_irqsave(&pg->client_lock, flags);
-		list_for_each_entry(client, &pg->clients, node)
-			client->pdr_notify(client->priv, new_state);
-		spin_unlock_irqrestore(&pg->client_lock, flags);
-		pg->client_state = new_state;
+	if (new_state == pg->service_state)
+		return;
+
+	event = kzalloc_obj(*event);
+	if (!event)
+		return;
+
+	event->state = new_state;
+	pg->service_state = new_state;
+
+	guard(spinlock_irqsave)(&pg->event_lock);
+
+	list_add_tail(&event->node, &pg->events);
+	queue_work(system_freezable_wq, &pg->deliver_work);
+}
+
+static void pmic_glink_notify_state(struct pmic_glink *pg, unsigned int state)
+{
+	struct pmic_glink_client *client;
+	unsigned long flags;
+
+	guard(mutex)(&pg->state_lock);
+
+	spin_lock_irqsave(&pg->client_lock, flags);
+	list_for_each_entry(client, &pg->clients, node)
+		client->pdr_notify(client->priv, state);
+	spin_unlock_irqrestore(&pg->client_lock, flags);
+	pg->client_state = state;
+}
+
+static void pmic_glink_deliver_work(struct work_struct *work)
+{
+	struct pmic_glink *pg = container_of(work, struct pmic_glink, deliver_work);
+	struct pmic_glink_event *event;
+	unsigned int dropped;
+	unsigned long flags;
+
+	for (;;) {
+		spin_lock_irqsave(&pg->event_lock, flags);
+		event = list_first_entry_or_null(&pg->events, struct pmic_glink_event, node);
+		if (!event) {
+			dropped = pg->num_dropped;
+			pg->num_dropped = 0;
+			spin_unlock_irqrestore(&pg->event_lock, flags);
+			break;
+		}
+
+		list_del(&event->node);
+		if (event->len)
+			pg->num_notifications--;
+		spin_unlock_irqrestore(&pg->event_lock, flags);
+
+		if (event->len)
+			pmic_glink_dispatch(pg, event->data, event->len);
+		else
+			pmic_glink_notify_state(pg, event->state);
+		kfree(event);
 	}
+
+	if (dropped)
+		dev_warn(pg->dev, "%u notifications lost\n", dropped);
+}
+
+static void pmic_glink_release_events(void *data)
+{
+	struct pmic_glink *pg = data;
+	struct pmic_glink_event *event, *tmp;
+
+	disable_work_sync(&pg->deliver_work);
+
+	list_for_each_entry_safe(event, tmp, &pg->events, node)
+		kfree(event);
 }
 
 static void pmic_glink_pdr_callback(int state, char *svc_path, void *priv)
@@ -240,7 +378,7 @@ static void pmic_glink_pdr_callback(int state, char *svc_path, void *priv)
 	guard(mutex)(&pg->state_lock);
 	pg->pdr_state = state;
 
-	pmic_glink_state_notify_clients(pg);
+	pmic_glink_update_state(pg);
 }
 
 static int pmic_glink_rpmsg_probe(struct rpmsg_device *rpdev)
@@ -260,7 +398,7 @@ static int pmic_glink_rpmsg_probe(struct rpmsg_device *rpdev)
 	pg->ept = rpdev->ept;
 	if (!pg->pdr_available)
 		pg->pdr_state = SERVREG_SERVICE_STATE_UP;
-	pmic_glink_state_notify_clients(pg);
+	pmic_glink_update_state(pg);
 
 	return 0;
 }
@@ -278,7 +416,7 @@ static void pmic_glink_rpmsg_remove(struct rpmsg_device *rpdev)
 	pg->ept = NULL;
 	if (!pg->pdr_available)
 		pg->pdr_state = SERVREG_SERVICE_STATE_DOWN;
-	pmic_glink_state_notify_clients(pg);
+	pmic_glink_update_state(pg);
 }
 
 static const struct rpmsg_device_id pmic_glink_rpmsg_id_match[] = {
@@ -315,6 +453,14 @@ static int pmic_glink_probe(struct platform_device *pdev)
 	spin_lock_init(&pg->client_lock);
 	mutex_init(&pg->state_lock);
 
+	INIT_LIST_HEAD(&pg->events);
+	spin_lock_init(&pg->event_lock);
+	INIT_WORK(&pg->deliver_work, pmic_glink_deliver_work);
+
+	ret = devm_add_action_or_reset(&pdev->dev, pmic_glink_release_events, pg);
+	if (ret)
+		return ret;
+
 	pg->data = of_device_get_match_data(&pdev->dev);
 	if (!pg->data)
 		return -EINVAL;
-- 
2.43.0

