# coding: utf-8
import pprint
import re  # noqa: F401

import six
from enum import Enum

class PaymentProcessed(object):


    _types = {
        'paymentId': 'str',
        'orderId': 'str',
        'total': 'float',
        'createdAt': 'datetime'
    }

    _attribute_map = {
        'paymentId': 'paymentId',
        'orderId': 'orderId',
        'total': 'total',
        'createdAt': 'createdAt'
    }

    def __init__(self, paymentId=None, orderId=None, total=None, createdAt=None):  # noqa: E501
        self._paymentId = None
        self._orderId = None
        self._total = None
        self._createdAt = None
        self.discriminator = None
        self.paymentId = paymentId
        self.orderId = orderId
        self.total = total
        self.createdAt = createdAt


    @property
    def paymentId(self):

        return self._paymentId

    @paymentId.setter
    def paymentId(self, paymentId):


        self._paymentId = paymentId


    @property
    def orderId(self):

        return self._orderId

    @orderId.setter
    def orderId(self, orderId):


        self._orderId = orderId


    @property
    def total(self):

        return self._total

    @total.setter
    def total(self, total):


        self._total = total


    @property
    def createdAt(self):

        return self._createdAt

    @createdAt.setter
    def createdAt(self, createdAt):


        self._createdAt = createdAt

    def to_dict(self):
        result = {}

        for attr, _ in six.iteritems(self._types):
            value = getattr(self, attr)
            if isinstance(value, list):
                result[attr] = list(map(
                    lambda x: x.to_dict() if hasattr(x, "to_dict") else x,
                    value
                ))
            elif hasattr(value, "to_dict"):
                result[attr] = value.to_dict()
            elif isinstance(value, dict):
                result[attr] = dict(map(
                    lambda item: (item[0], item[1].to_dict())
                    if hasattr(item[1], "to_dict") else item,
                    value.items()
                ))
            else:
                result[attr] = value
        if issubclass(PaymentProcessed, dict):
            for key, value in self.items():
                result[key] = value

        return result

    def to_str(self):
        return pprint.pformat(self.to_dict())

    def __repr__(self):
        return self.to_str()

    def __eq__(self, other):
        if not isinstance(other, PaymentProcessed):
            return False

        return self.__dict__ == other.__dict__

    def __ne__(self, other):
        return not self == other

