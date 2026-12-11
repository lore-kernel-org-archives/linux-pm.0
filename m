Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005941;
	b=H27xIu7S5wsH08bRylMdXpobx1O00M2CVoWJZsqtoVuObE8l2fhclGCUL0J2cKpD8E79
	 QxqOhc+yu6/QgV9pTeWx8taZBhWmRxSBGOnmkpM/+xQ6XapeTjcM5t55SaKmLU1ik24o9
	 NsCUcB7zRyQsRuuklPXTk9J5zCGcfxQkqaMCT/4HUn/xORaRe5N0MXasI51fBDH3fwBYp
	 erVcYYkk4CWHJdRgSBpf4QqoB4hbL48/YxwLEmNW3OL0i1/aFn2uHZb3TuWiu2SBYNKG5
	 Us5Iq8kq+XClxgmD9AxVy41PoUHnW7VjEKw4+QCcnJXwjka94V7S/MPW/GvlySfdYVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ds0UHg0HM5rOXx/wnfyZKJrm0WsoyRlqnaoqWaQZggo=;
	b=iAaMBBeP+FXRQymGp4Hxk3dbYu4w/cYqsqQa3F3gENuZJPW/n0L8AlZPMyc+5siG2PS9
	 YDnZ4gKCGxGJJ7j3AQRqsRl6ZzVwJz+fbUetohRrGmKJeUOq2Fsrp9apiLU98vcXmYBY3
	 arY7ND2ACaBRc4q0IE9T+je5MZ8GLyMcfrmfKsPpnV24JvjCR2Z7nMgCGYrqoN3qWUKWM
	 ezRWbXWYlhyKLz1+XMnKzaoHmzMUnquo5nYGwQ78UdY9FKFg2LPjpmPF+Vs1DJS8uQBfb
	 uOaOovOVl38w9dvC9GwKXklnC3rzVUPp2SM+K+vdt7kk/MOqjt7VfzDEvnNNHOmCBmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QAI2uDEh;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D392F606A327
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 16:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D392F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QAI2uDEh
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48dee593f18so797487f8f.3
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 08:19:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005939; x=1797610739; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ds0UHg0HM5rOXx/wnfyZKJrm0WsoyRlqnaoqWaQZggo=;
        b=QAI2uDEhD3X+InEpaMHgzi7FISwDod7WAST0ARvRxVIwTDTQ/GBIqFZMbsJeitknH9
         +BqCrwtZq9mDruCYsyS/wQxfqkdBYUtJUMFn7/Oup2UG1HH2Rj2UpVKFt938tCEOdhUg
         3/pYjQoS83oikuU7COJIFj0O8kEbGf/hTulU85aa/XKBzI4sg6eCGjOO19hWxWBg2kQc
         waX0MkEvxzgkRjNmHVbpnzHUkgWOm3qUtfcDwj8tJprhUfi3CjqNQaBKo9vT/R7QvwpW
         7CoVan7iOeaNVjmHUzaLUkzcpuiXZRMR+l49oc3rKHHwx+YAh7fTZXOSU3VmNxvH1msm
         3qCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005939; x=1797610739;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ds0UHg0HM5rOXx/wnfyZKJrm0WsoyRlqnaoqWaQZggo=;
        b=q9a3/3nD6XWqZLrZvHRij3R5J+vOqkfpCH9pL1FYQv0Fder6+Dv0e69pdP1BtBIk7F
         e+KT85aqLkwpWKVfW+yzov82lhBdbVIEG0/zjf6qB1GS0Bj+6MJSA/2R20vAqkLDbUvo
         uOUeGgrD8XJymXjWFmhIEXzCcCgBPiY01IFEzeAuVhFDhkS+IJOGmt28xsSPnUYQIiuY
         Iu8n/K08zDPzP9hPcAGpOijxSkuJVUXke4t6XJbNh3lGNngl1vK2ZzJrJlTYXmjbZKca
         vN82yQNbVdI3iM+7S17ZF+iGiTjU8JmtF3hKX8OOz9HmXdfHjQt8Z70ixlZF1jMCw713
         F6QQ==
X-Forwarded-Encrypted: i=1; AL+hErHdAWxk/v5yZYrBbpyXBAP5i+p2vJIbIyerGXfb0TnG7dxNGXS6JOdPQjcyUa/zK53mHUJc2lWj5Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z+5n4f5dZWJRE8BZO77e0xs+CeCWGF9l1mTz3zImKXrUNO6OBk4
	pREokYhGBkKpkE1/gMtmW54jaqokvFr+ZlDwc6p1Yo9lN9TKsicaNzAz
X-Gm-Gg: AZFdTZdjdZMcVfzhoNK9fNrG+tt4j8ySrHdDLHrfL09CXpaBJ86zW7yUm8vN/vLZSzQ
	UMYxnNJKOjJjg4VLMf5DBTF5BFswGJ/IftqVfnEp+HxTNbolZ0SrQSxNn/nqJs4kbR/Fxj6yXhZ
	NGftTaJoC380rVVmX2ziLjfulkryMTRglTajWOYQX4M3Ien3mF1svwU1HaxmCkYdSgl18x4YQ6o
	+Ni4eKS49A1qDaVY9QNggovRyf8K2BfVvKNba7BO31CPqIqMqDlqosfNkbzWJTjveq1kqv17B/Y
	uRf84cDJYAVfiVS0Vvs0uNzN3vxPYYNgzCmO17D6cQpbnAeaKQOFFSMPB4juxQOoVPbNbDelkkS
	8GNj5So3L+OC2fx7H458AcfEEjnAeWki2PrT9LLg73vh+udOeA537YTXNRsFzfCG02KEtXUvMlC
	4oKBWRVmhth2y//FGR1Bqh2PQLcquMM2iIu496akN8PPPOqnJAGH424RetesDQVbk7YVJdy4/Fv
	t6iT8zrN/0exjiuIRu88rkxGNLJ2x0UQJssxZGh/YQ1Pzutca1nN+G8skYRavnYteyHhqBnCd35
	9XWCSz+vHbrvShZQqwlRYgbUVLUt4nxak97Tbb4vW0EI6Rvu07dmy7m5h1a+0Ptkem4B+SU32K+
	dZ5PBo5rTnimN7okd3lw=
X-Received: by 2002:a05:600c:8b17:b0:4a2:a9:ed87 with SMTP id 5b1f17b1804b1-4bc27a17a65mr64641475e9.19.1797005939133;
        Fri, 11 Dec 2026 08:18:59 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4960absm87130085e9.8.2026.12.11.08.18.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:58 -0800 (PST)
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
Subject: [PATCH v3 5/7] soc: qcom: pmic_glink: Report wakeup events on behalf of clients
Date: Fri, 11 Dec 2026 18:16:06 +0200
Message-ID: <20261211161608.1773-6-tvlad744@gmail.com>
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

The GLINK interrupt is not a wakeup interrupt, as most PMIC GLINK
messages must not wake up the system, and the clients get notifications
only after the system has resumed.

Report the wakeup events in pmic_glink, when a notification arrives: it
is a wakeup event if the device of the client may wake up the system and
the optional wakeup filter of the client accepts it. Use a wakeup source
of pmic_glink, and keep it active until the queued notifications have
been passed on, so that the system does not go back to sleep before that.

No client enables wakeup yet, so nothing changes for them.

Tested-by: Joonhoe Kim <26rote@gmail.com> # Lenovo Y700 Gen 5 (TB323FU)
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/soc/qcom/pmic_glink.c       | 80 +++++++++++++++++++++++++++++
 include/linux/soc/qcom/pmic_glink.h |  2 +
 2 files changed, 82 insertions(+)

diff --git a/drivers/soc/qcom/pmic_glink.c b/drivers/soc/qcom/pmic_glink.c
index 805c4ee85bba..a25d7967629d 100644
--- a/drivers/soc/qcom/pmic_glink.c
+++ b/drivers/soc/qcom/pmic_glink.c
@@ -9,12 +9,14 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
+#include <linux/pm_wakeup.h>
 #include <linux/rpmsg.h>
 #include <linux/slab.h>
 #include <linux/soc/qcom/pdr.h>
 #include <linux/soc/qcom/pmic_glink.h>
 #include <linux/spinlock.h>
 #include <linux/string.h>
+#include <linux/suspend.h>
 #include <linux/workqueue.h>
 
 #define PMIC_GLINK_SEND_TIMEOUT (5 * HZ)
@@ -61,6 +63,8 @@ struct pmic_glink {
 	unsigned int num_notifications;
 	unsigned int num_dropped;
 	struct work_struct deliver_work;
+
+	struct wakeup_source *ws;
 };
 
 static struct pmic_glink *__pmic_glink;
@@ -70,10 +74,12 @@ struct pmic_glink_client {
 	struct list_head node;
 
 	struct pmic_glink *pg;
+	struct device *dev;
 	unsigned int id;
 
 	void (*cb)(const void *data, size_t len, void *priv);
 	void (*pdr_notify)(void *priv, int state);
+	bool (*wakeup_filter)(const void *data, size_t len, void *priv);
 	void *priv;
 };
 
@@ -96,6 +102,22 @@ static void _devm_pmic_glink_release_client(struct device *dev, void *res)
 	spin_unlock_irqrestore(&pg->client_lock, flags);
 }
 
+/**
+ * devm_pmic_glink_client_alloc() - allocate a client of the PMIC GLINK service
+ * @dev:	client device, a child of the pmic_glink device
+ * @id:		owner of the messages for the client
+ * @cb:		called, in atomic context, with the messages for the client
+ * @pdr:	called, in atomic context, with the state of the remote service
+ * @priv:	passed to @cb, @pdr and the wakeup filter
+ *
+ * A notification for a client whose @dev may wake up the system, see
+ * device_may_wakeup(), is a wakeup event, unless the wakeup filter of the
+ * client rejects it. Notifications that arrive during system sleep reach @cb
+ * once the system has resumed, only the latest one of identical notifications.
+ *
+ * Return: the client, to be registered with pmic_glink_client_register(), or
+ * an ERR_PTR() on failure.
+ */
 struct pmic_glink_client *devm_pmic_glink_client_alloc(struct device *dev,
 						       unsigned int id,
 						       void (*cb)(const void *, size_t, void *),
@@ -110,6 +132,7 @@ struct pmic_glink_client *devm_pmic_glink_client_alloc(struct device *dev,
 		return ERR_PTR(-ENOMEM);
 
 	client->pg = pg;
+	client->dev = dev;
 	client->id = id;
 	client->cb = cb;
 	client->pdr_notify = pdr;
@@ -122,6 +145,22 @@ struct pmic_glink_client *devm_pmic_glink_client_alloc(struct device *dev,
 }
 EXPORT_SYMBOL_GPL(devm_pmic_glink_client_alloc);
 
+/**
+ * pmic_glink_client_set_wakeup_filter() - select the wakeup notifications
+ * @client:	client from devm_pmic_glink_client_alloc(), not registered yet
+ * @filter:	called, in atomic context, with each notification for the client
+ *		while its device may wake up the system; returns true to wake
+ *		the system up
+ *
+ * Without a filter, every notification for the client is a wakeup event.
+ */
+void pmic_glink_client_set_wakeup_filter(struct pmic_glink_client *client,
+					 bool (*filter)(const void *, size_t, void *))
+{
+	client->wakeup_filter = filter;
+}
+EXPORT_SYMBOL_GPL(pmic_glink_client_set_wakeup_filter);
+
 void pmic_glink_client_register(struct pmic_glink_client *client)
 {
 	struct pmic_glink *pg = client->pg;
@@ -168,6 +207,24 @@ int pmic_glink_send(struct pmic_glink_client *client, void *data, size_t len)
 }
 EXPORT_SYMBOL_GPL(pmic_glink_send);
 
+static bool pmic_glink_is_wakeup_event(struct pmic_glink *pg, const void *data, size_t len)
+{
+	const struct pmic_glink_hdr *hdr = data;
+	struct pmic_glink_client *client;
+
+	guard(spinlock_irqsave)(&pg->client_lock);
+
+	list_for_each_entry(client, &pg->clients, node) {
+		if (client->id != le32_to_cpu(hdr->owner) || !device_may_wakeup(client->dev))
+			continue;
+
+		if (!client->wakeup_filter || client->wakeup_filter(data, len, client->priv))
+			return true;
+	}
+
+	return false;
+}
+
 static void pmic_glink_dispatch(struct pmic_glink *pg, const void *data, size_t len)
 {
 	const struct pmic_glink_hdr *hdr = data;
@@ -224,6 +281,7 @@ static int pmic_glink_rpmsg_callback(struct rpmsg_device *rpdev, void *data,
 {
 	struct pmic_glink_hdr *hdr;
 	struct pmic_glink *pg = dev_get_drvdata(&rpdev->dev);
+	bool wakeup;
 
 	if (len < sizeof(*hdr)) {
 		dev_warn(pg->dev, "ignoring truncated message\n");
@@ -238,8 +296,16 @@ static int pmic_glink_rpmsg_callback(struct rpmsg_device *rpdev, void *data,
 		return 0;
 	}
 
+	wakeup = pmic_glink_is_wakeup_event(pg, data, len);
+
 	guard(spinlock_irqsave)(&pg->event_lock);
 
+	/* Keep the system awake until the notification has been passed on */
+	if (wakeup) {
+		__pm_stay_awake(pg->ws);
+		pm_system_wakeup();
+	}
+
 	pmic_glink_add_notification(pg, data, len);
 	queue_work(system_freezable_wq, &pg->deliver_work);
 
@@ -340,6 +406,7 @@ static void pmic_glink_deliver_work(struct work_struct *work)
 		if (!event) {
 			dropped = pg->num_dropped;
 			pg->num_dropped = 0;
+			__pm_relax(pg->ws);
 			spin_unlock_irqrestore(&pg->event_lock, flags);
 			break;
 		}
@@ -435,6 +502,11 @@ static struct rpmsg_driver pmic_glink_rpmsg_driver = {
 	},
 };
 
+static void pmic_glink_unregister_wakeup_source(void *ws)
+{
+	wakeup_source_unregister(ws);
+}
+
 static int pmic_glink_probe(struct platform_device *pdev)
 {
 	struct pdr_service *service;
@@ -453,6 +525,14 @@ static int pmic_glink_probe(struct platform_device *pdev)
 	spin_lock_init(&pg->client_lock);
 	mutex_init(&pg->state_lock);
 
+	pg->ws = wakeup_source_register(&pdev->dev, dev_name(&pdev->dev));
+	if (!pg->ws && IS_ENABLED(CONFIG_PM_SLEEP))
+		return -ENOMEM;
+
+	ret = devm_add_action_or_reset(&pdev->dev, pmic_glink_unregister_wakeup_source, pg->ws);
+	if (ret)
+		return ret;
+
 	INIT_LIST_HEAD(&pg->events);
 	spin_lock_init(&pg->event_lock);
 	INIT_WORK(&pg->deliver_work, pmic_glink_deliver_work);
diff --git a/include/linux/soc/qcom/pmic_glink.h b/include/linux/soc/qcom/pmic_glink.h
index 7cddf1027752..786d2f35a9a9 100644
--- a/include/linux/soc/qcom/pmic_glink.h
+++ b/include/linux/soc/qcom/pmic_glink.h
@@ -28,6 +28,8 @@ struct pmic_glink_client *devm_pmic_glink_client_alloc(struct device *dev,
 						       void (*cb)(const void *, size_t, void *),
 						       void (*pdr)(void *, int),
 						       void *priv);
+void pmic_glink_client_set_wakeup_filter(struct pmic_glink_client *client,
+					 bool (*filter)(const void *, size_t, void *));
 void pmic_glink_client_register(struct pmic_glink_client *client);
 
 #endif
-- 
2.43.0

