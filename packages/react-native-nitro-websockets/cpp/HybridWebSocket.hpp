//
//  HybridWebSocket.hpp
//  Pods
//
//  Created by Ritesh Shukla on 20.03.26.
//

#pragma once

#include <NitroFetchWebsockets/HybridHybridWebSocketSpec.hpp>
#include "WebSocketConnectionBase.hpp"

#include <functional>
#include <optional>
#include <memory>

namespace margelo::nitro::nitrofetchwebsockets {


class HybridWebSocket : public HybridHybridWebSocketSpec {
public:
  using OnOpenCallback = Callback<void()>;
  using OnMessageCallback = Callback<void(const HybridWebSocketMessageEvent&)>;
  using OnCloseCallback = Callback<void(const WebSocketCloseEvent&)>;
  using OnErrorCallback = Callback<void(const std::string&)>;

  HybridWebSocket();
  ~HybridWebSocket() override;

  WebSocketReadyState getReadyState() override;
  std::string getUrl() override;
  double getBufferedAmount() override;
  std::string getProtocol() override;
  std::string getExtensions() override;

  std::optional<OnOpenCallback> getOnOpen() override;
  void setOnOpen(const std::optional<OnOpenCallback>& cb) override;

  std::optional<OnMessageCallback> getOnMessage() override;
  void setOnMessage(const std::optional<OnMessageCallback>& cb) override;

  std::optional<OnCloseCallback> getOnClose() override;
  void setOnClose(const std::optional<OnCloseCallback>& cb) override;

  std::optional<OnErrorCallback> getOnError() override;
  void setOnError(const std::optional<OnErrorCallback>& cb) override;

  void connect(const std::string& url,
               const std::vector<std::string>& protocols,
               const std::unordered_map<std::string, std::string>& headers) override;

  void close(double code, const std::string& reason) override;
  void send(const std::string& data) override;
  void sendBinary(const ArrayBuffer& data) override;

  static std::shared_ptr<WebSocketConnectionBase> createConnection();

private:
  void bindCallbacks();

  std::shared_ptr<WebSocketConnectionBase> _conn;
  std::optional<OnOpenCallback> _onOpen;
  std::optional<OnMessageCallback> _onMessage;
  std::optional<OnCloseCallback> _onClose;
  std::optional<OnErrorCallback> _onError;
};

} // namespace margelo::nitro::nitrofetchwebsockets
