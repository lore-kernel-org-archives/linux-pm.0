Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561176;
	b=K5dwi91xhVrZeGIoXL4UvVlQMH+v4he1Ql56Bo0hkFCiIf8uEL68YD/CsuGZpKEuQYr/
	 E9/KyP2pTzMFqV7aXEL+zWlLWKGYZvIAtxFXHnZqzIAWssOcCvjC7KyawGnj4RHX9vC+6
	 0PJhtO5/gRyXfWXgFBoPkIunnyTvdwdIqgwuSfNFXkHlCPgENUtaNmdXd/ppNVvB7lkFA
	 b6Uyv6hzi1hv0punx/YmNYXqzvgsJb5CLle8iUCT+2Fh1fm/XFa66fso4HIxVmBQMpXDy
	 cpzHmvEfNlzLWLUCRs2X32cRsMsSNVMHrP1uOtKUGUZyXk0ImSv71iDCKrrB7Q1HEHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561176;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=so6hLkpKbax/oVVIyVHFyGwoJQ9rScXTtTJjb7zhe+4=;
	b=cWVOXwxHl5jyWf5tzEGNwb2+BVHv3XfA4earc5a9Wr0JZsTcs9jR3VxnVtG1JJICJfc2
	 1SLrcLBRfT4lr/Yt7myPGucPVQNPbK2Zx65c01rGHWAYAVrpyfRreTqOqipPOie3TczJe
	 HywRMLCsPLTqJDwTa/5CARDgA6WMu6vEdwYRgZmhjq6tCSUhVNFeCA1x76NnJzVl3gQSx
	 ir78d9ZuKGuJUqEBrebirXZLEMZdsZcMS7L0D2jeMIZTr2hDNrVr60CEftjWQvQjLo0za
	 1+6IpJ/yhlcxcw19rZ9ObuhRIeROzaC1+h2Y7Wj8Ojgh9MZH/Mw2sawI0//l1zk+gwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gutMBsD4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F184C606AEA4;
	Tue, 29 Dec 2026 16:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gutMBsD4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561175;
	b=HPv9fbd0R79Oz6kA+hmhzntn+Vdd5kKH1XcsIJHM1nJQhWB8s0wxcJ8Xy3LtnkOGWnUa
	 7tr/ukfvUMQNl9P/VQe/ylvMJQEv+ZNxeuhkPwZRGY4Js5zT6Hqu1RO284vWClSZJ/Nrb
	 xjdA7ovMq3q4ulH2MvWmdhn+jchUSJ3mLMCyDroj+B5P7wiMyusJ0enH89n0urTPrvYLd
	 MxzwOzIeCY9lcZxG5HgZH/0pH+XyIty5MEuQi2b94At0TbGEGhBp4vfMcf8HHMddVvs8F
	 ob5uWIsKN7mibetZF+HumE8NBXRn4IZ6YzrObEpHw9fwZHqzmy0+wf8yIEy9NfUTi3w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561175;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=so6hLkpKbax/oVVIyVHFyGwoJQ9rScXTtTJjb7zhe+4=;
	b=YlbBsb2jEmkik/R40SeciclR0sduoYaQXz2D8owE2zeMfykZ5+TRDFHgJbPhFf40PB5I
	 7VZ7RbpmMrDIcZaHS8I8legZ6ZrDsYJ4/HM0rHi37mVdor26uJO3JvmZdevhP+xQCKm5T
	 PnYOJmUBBuo+isOdzMA/Es975G2P02HzQ5D4OkeW3ruTjOYPm4KMYGvefAraA+YqNndzS
	 D7g/0xquFYZOd+EzoxktXUDC94UFcxW7MRqAcc20lbPcGDwbN4uonLicm1jCjvIGm7imF
	 y3MxYvNyLalcfrMP5IFWpXVKjsfNrZYHnpl3xRRksZ1Xw7Xb57Lri0knz1MmqV0RQ9Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B03F01F00AF5;
	Tue, 29 Dec 2026 16:19:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561175;
	bh=so6hLkpKbax/oVVIyVHFyGwoJQ9rScXTtTJjb7zhe+4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gutMBsD4DunUQ32ou/hnlWtvlBnarjdcEJW3V6N9x5++ayd4Tvqwaj6Mb4JyYcp/U
	 LV0qjc6YrwlERpOVt5khzjMMOsRcMz509alrAh9Rhx+S8YgabeJrfFBz5lUEVTqaQW
	 tR9rCYFfkXp4LnrAef+D1UxUR6yHGMbInk5lSEHLeBEIFqYJ39/8ouUfzNWaaz4ejg
	 pZYh+pg9Mpe69PqhWyjnxCCgZf+IMBeg2pslVHWRfsdyXkrmB7IQc09SUCNMMAfZuB
	 +5bYf0nkMKT3/ik412awXERyKOBVLz74LqdIhV5QY0dJLUQFxbocoigiqVXZyaWl5M
	 H8vwhdPWaYQDg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F1AB65879F;
	Tue, 29 Dec 2026 16:19:17 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:16 +0200
Subject: [PATCH RFC v2 20/55] iio: inkern: Add a way to get a channel from
 its specifier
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-20-93df25316059@oss.qualcomm.com>
References: <20261229-b4-spmi-pmic-flat-v2-0-93df25316059@oss.qualcomm.com>
In-Reply-To: <20261229-b4-spmi-pmic-flat-v2-0-93df25316059@oss.qualcomm.com>
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
 Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Sebastian Reichel <sre@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Nam Tran <trannamatk@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org, 
 linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, 
 linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, 
 linux-sound@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6394;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=B8vVd76CxF/4fP+CgO8B4ZmUX4hJ7Ty78FFsiG7WCJQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM906f5YYuyay4qam2hZz1VbdN59JsQ8syFbqi
 HaDXb0dy7mJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdOgAKCRCLPIo+Aiko
 1SGPB/0a/MSVx/6fPxGo/WRUQQbz3QRQezX6rJcNlRboEgpQhSmXh1lgVtjJarqfoPqkm8Za3XJ
 3AkBBHBu4MRqOnqtdVAmHN9pxdk/HWZ3Q1pyhUGxHykZtkxDPFD76yt5wO7vQB2XmBX0fbk5wX0
 7hxEP8ASGFZOlghkgbQPR0QAGyIuwz6seZ/y/Z9be14rXkasJ6RQMi81/AoCcPpfk2FibhF1GE5
 utR40dM6tILTKEfVJGsv6kJ93HE9GkBI5n3ThUiZ0UpwC4Sn0kNqdq1qHHIuPecuAnsKECfLQmB
 eoSgwQ4/Sh5XgecOUM7shDqYlBN1XwwTAn8wjXucjEA+LlA/
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Consumers can get a channel only from their io-channels property. Some of
them refer to the channels in another way: a thermal monitor of a PMIC
ADC can be described by the node of the ADC, with each monitored channel
being one of its channel subnodes. Such a consumer has the node of the
provider and the channel number, but no io-channels property to look
them up in.

Split the lookup of the provider and the translation of the specifier out
of __fwnode_iio_channel_get() and export it, along with a resource managed
variant, to get the channel described by a specifier.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iio/inkern.c         | 78 ++++++++++++++++++++++++++++++++++----------
 include/linux/iio/consumer.h | 30 +++++++++++++++++
 2 files changed, 91 insertions(+), 17 deletions(-)

diff --git a/drivers/iio/inkern.c b/drivers/iio/inkern.c
index 565beff763a8..5f584b4e7065 100644
--- a/drivers/iio/inkern.c
+++ b/drivers/iio/inkern.c
@@ -141,26 +141,17 @@ static int __fwnode_iio_simple_xlate(struct iio_dev *indio_dev,
 	return iiospec->args[0];
 }
 
-static int __fwnode_iio_channel_get(struct iio_channel *channel,
-				    struct fwnode_handle *fwnode, int index)
+static int __fwnode_iio_channel_get_by_args(struct iio_channel *channel,
+					    const struct fwnode_reference_args *iiospec)
 {
 	struct iio_dev_opaque *iio_dev_opaque;
-	struct fwnode_reference_args iiospec;
 	struct device *idev;
 	struct iio_dev *indio_dev;
-	int err;
-
-	err = fwnode_property_get_reference_args(fwnode, "io-channels",
-						 "#io-channel-cells", 0,
-						 index, &iiospec);
-	if (err)
-		return err;
+	int index;
 
-	idev = bus_find_device_by_fwnode(&iio_bus_type, iiospec.fwnode);
-	if (!idev) {
-		fwnode_handle_put(iiospec.fwnode);
+	idev = bus_find_device_by_fwnode(&iio_bus_type, iiospec->fwnode);
+	if (!idev)
 		return -EPROBE_DEFER;
-	}
 
 	indio_dev = dev_to_iio_dev(idev);
 	channel->indio_dev = indio_dev;
@@ -169,11 +160,10 @@ static int __fwnode_iio_channel_get(struct iio_channel *channel,
 		if (!indio_dev->info)
 			index = -EPROBE_DEFER;
 		else if (indio_dev->info->fwnode_xlate)
-			index = indio_dev->info->fwnode_xlate(indio_dev, &iiospec);
+			index = indio_dev->info->fwnode_xlate(indio_dev, iiospec);
 		else
-			index = __fwnode_iio_simple_xlate(indio_dev, &iiospec);
+			index = __fwnode_iio_simple_xlate(indio_dev, iiospec);
 	}
-	fwnode_handle_put(iiospec.fwnode);
 	if (index < 0)
 		goto err_put;
 	channel->channel = &indio_dev->channels[index];
@@ -185,6 +175,41 @@ static int __fwnode_iio_channel_get(struct iio_channel *channel,
 	return index;
 }
 
+static int __fwnode_iio_channel_get(struct iio_channel *channel,
+				    struct fwnode_handle *fwnode, int index)
+{
+	struct fwnode_reference_args iiospec;
+	int err;
+
+	err = fwnode_property_get_reference_args(fwnode, "io-channels",
+						 "#io-channel-cells", 0,
+						 index, &iiospec);
+	if (err)
+		return err;
+
+	err = __fwnode_iio_channel_get_by_args(channel, &iiospec);
+	fwnode_handle_put(iiospec.fwnode);
+
+	return err;
+}
+
+struct iio_channel *fwnode_iio_channel_get_by_args(const struct fwnode_reference_args *iiospec)
+{
+	int err;
+
+	struct iio_channel *channel __free(kfree) =
+		kzalloc_obj(*channel);
+	if (!channel)
+		return ERR_PTR(-ENOMEM);
+
+	err = __fwnode_iio_channel_get_by_args(channel, iiospec);
+	if (err)
+		return ERR_PTR(err);
+
+	return_ptr(channel);
+}
+EXPORT_SYMBOL_NS_GPL(fwnode_iio_channel_get_by_args, "IIO_CONSUMER");
+
 static struct iio_channel *fwnode_iio_channel_get(struct fwnode_handle *fwnode,
 						  int index)
 {
@@ -445,6 +470,25 @@ struct iio_channel *devm_fwnode_iio_channel_get_by_name(struct device *dev,
 }
 EXPORT_SYMBOL_NS_GPL(devm_fwnode_iio_channel_get_by_name, "IIO_CONSUMER");
 
+struct iio_channel *
+devm_fwnode_iio_channel_get_by_args(struct device *dev,
+				    const struct fwnode_reference_args *iiospec)
+{
+	struct iio_channel *channel;
+	int ret;
+
+	channel = fwnode_iio_channel_get_by_args(iiospec);
+	if (IS_ERR(channel))
+		return channel;
+
+	ret = devm_add_action_or_reset(dev, devm_iio_channel_free, channel);
+	if (ret)
+		return ERR_PTR(ret);
+
+	return channel;
+}
+EXPORT_SYMBOL_NS_GPL(devm_fwnode_iio_channel_get_by_args, "IIO_CONSUMER");
+
 struct iio_channel *iio_channel_get_all(struct device *dev)
 {
 	const char *name;
diff --git a/include/linux/iio/consumer.h b/include/linux/iio/consumer.h
index b9593d24950c..cfb1e34261b4 100644
--- a/include/linux/iio/consumer.h
+++ b/include/linux/iio/consumer.h
@@ -14,6 +14,7 @@ struct iio_dev;
 struct iio_chan_spec;
 struct device;
 struct fwnode_handle;
+struct fwnode_reference_args;
 
 /**
  * struct iio_channel - everything needed for a consumer to use a channel
@@ -127,6 +128,35 @@ struct iio_channel *devm_fwnode_iio_channel_get_by_name(struct device *dev,
 							struct fwnode_handle *fwnode,
 							const char *consumer_channel);
 
+/**
+ * fwnode_iio_channel_get_by_args() - get the channel of a provider
+ * @iiospec:		Provider firmware node and channel specifier
+ *
+ * Gets the channel described by @iiospec, for consumers which identify the
+ * channel otherwise than by an io-channels property. The caller keeps its
+ * reference to the firmware node of the provider.
+ *
+ * Returns a pointer to negative errno if it is not able to get the iio channel
+ * otherwise returns valid pointer for iio channel.
+ */
+struct iio_channel *fwnode_iio_channel_get_by_args(const struct fwnode_reference_args *iiospec);
+
+/**
+ * devm_fwnode_iio_channel_get_by_args() - Resource managed version of
+ *					   fwnode_iio_channel_get_by_args().
+ * @dev:		Pointer to consumer device.
+ * @iiospec:		Provider firmware node and channel specifier
+ *
+ * Returns a pointer to negative errno if it is not able to get the iio channel
+ * otherwise returns valid pointer for iio channel.
+ *
+ * The allocated iio channel is automatically released when the device is
+ * unbound.
+ */
+struct iio_channel *
+devm_fwnode_iio_channel_get_by_args(struct device *dev,
+				    const struct fwnode_reference_args *iiospec);
+
 struct iio_cb_buffer;
 /**
  * iio_channel_get_all_cb() - register callback for triggered capture

-- 
2.47.3


